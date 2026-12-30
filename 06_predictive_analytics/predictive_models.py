import os, json
from pathlib import Path
import numpy as np
import pandas as pd
from scipy.optimize import minimize

ROOT = Path(__file__).resolve().parents[1]
CSV_DIR = str(ROOT / "02_data_cleaning" / "cleaned_csvs")
ML_DIR = str(ROOT / "06_predictive_analytics")
CHART_DIR = str(ROOT / "outputs" / "charts")

rng = np.random.default_rng(42)

def train_test_split_idx(n, test_size=0.2, seed=42):
    r = np.random.default_rng(seed)
    idx = r.permutation(n)
    cut = int(n * (1 - test_size))
    return idx[:cut], idx[cut:]

def reg_metrics(y_true, y_pred):
    rmse = float(np.sqrt(np.mean((y_true - y_pred) ** 2)))
    mae = float(np.mean(np.abs(y_true - y_pred)))
    ss_res = np.sum((y_true - y_pred) ** 2)
    ss_tot = np.sum((y_true - np.mean(y_true)) ** 2)
    r2 = float(1.0 - ss_res / ss_tot) if ss_tot > 0 else 0.0
    return {"RMSE": round(rmse, 2), "MAE": round(mae, 2), "R2": round(r2, 4)}

# Fast Regression Decision Tree (CART) in pure NumPy
class FastRegTree:
    def __init__(self, max_depth=7, min_samples_leaf=8, max_features=None, seed=42):
        self.max_depth = max_depth
        self.min_samples_leaf = min_samples_leaf
        self.max_features = max_features
        self.rng = np.random.default_rng(seed)
        self.tree = None

    def _fit(self, X, y, depth):
        n, p = X.shape
        if depth >= self.max_depth or n < 2 * self.min_samples_leaf or np.var(y) < 1e-8:
            return float(np.mean(y))
        feats = np.arange(p)
        if self.max_features is not None and self.max_features < p:
            feats = self.rng.choice(p, size=self.max_features, replace=False)
        best_gain = 0.0
        best_f, best_t = None, None
        total_sse = np.sum((y - np.mean(y)) ** 2)
        for f in feats:
            col = X[:, f]
            qs = np.unique(np.quantile(col, np.linspace(0.1, 0.9, 9)))
            for t in qs:
                left = col <= t
                nl = int(np.sum(left))
                nr = n - nl
                if nl < self.min_samples_leaf or nr < self.min_samples_leaf:
                    continue
                yl, yr = y[left], y[~left]
                sse = np.sum((yl - yl.mean()) ** 2) + np.sum((yr - yr.mean()) ** 2)
                gain = total_sse - sse
                if gain > best_gain:
                    best_gain, best_f, best_t = gain, f, float(t)
        if best_f is None:
            return float(np.mean(y))
        left = X[:, best_f] <= best_t
        return (best_f, best_t, self._fit(X[left], y[left], depth + 1), self._fit(X[~left], y[~left], depth + 1))

    def fit(self, X, y):
        self.tree = self._fit(X, y, 0)
        return self

    def _pred_one(self, node, x):
        while isinstance(node, tuple):
            f, t, l, r = node
            node = l if x[f] <= t else r
        return node

    def predict(self, X):
        return np.array([self._pred_one(self.tree, row) for row in X], dtype=float)

class FastRandomForestReg:
    def __init__(self, n_estimators=25, max_depth=8, min_samples_leaf=6, seed=42):
        self.n_estimators = n_estimators
        self.max_depth = max_depth
        self.min_samples_leaf = min_samples_leaf
        self.seed = seed
        self.trees = []

    def fit(self, X, y):
        n, p = X.shape
        r = np.random.default_rng(self.seed)
        mf = max(1, int(np.sqrt(p)))
        self.trees = []
        for i in range(self.n_estimators):
            idx = r.integers(0, n, size=n)
            t = FastRegTree(self.max_depth, self.min_samples_leaf, max_features=mf, seed=self.seed + i)
            t.fit(X[idx], y[idx])
            self.trees.append(t)
        return self

    def predict(self, X):
        preds = np.column_stack([t.predict(X) for t in self.trees])
        return preds.mean(axis=1)

class FastGradientBoostingReg:
    def __init__(self, n_estimators=35, lr=0.1, max_depth=4, min_samples_leaf=8, seed=42):
        self.n_estimators = n_estimators
        self.lr = lr
        self.max_depth = max_depth
        self.min_samples_leaf = min_samples_leaf
        self.seed = seed
        self.trees = []
        self.init_val = 0.0

    def fit(self, X, y):
        self.init_val = float(np.mean(y))
        pred = np.full(len(y), self.init_val)
        self.trees = []
        for i in range(self.n_estimators):
            resid = y - pred
            t = FastRegTree(self.max_depth, self.min_samples_leaf, seed=self.seed + i)
            t.fit(X, resid)
            pred += self.lr * t.predict(X)
            self.trees.append(t)
        return self

    def predict(self, X):
        pred = np.full(len(X), self.init_val)
        for t in self.trees:
            pred += self.lr * t.predict(X)
        return pred

def fit_ridge(X, y, alpha=1.0):
    Xb = np.column_stack([np.ones(len(X)), X])
    I = np.eye(Xb.shape[1])
    I[0, 0] = 0.0
    w = np.linalg.solve(Xb.T @ Xb + alpha * I, Xb.T @ y)
    return w

def pred_ridge(X, w):
    Xb = np.column_stack([np.ones(len(X)), X])
    return Xb @ w

def run_all_models():
    results = {}

    # 1. RENTAL PRICE PREDICTION (rental_listings 2025)
    r25 = pd.read_csv(f"{CSV_DIR}/rental_listings.csv").dropna(
        subset=["bhk", "bathrooms", "area_sqft_unspecified", "monthly_asking_rent_inr", "locality_key"]
    ).copy()
    r25 = r25[(r25["monthly_asking_rent_inr"] >= 5000) & (r25["monthly_asking_rent_inr"] <= 150000) & (r25["area_sqft_unspecified"] <= 5000)]
    tr, te = train_test_split_idx(len(r25), 0.2, seed=42)
    # Train-only locality target encoding; training rows contribute to their own group medians. No held-out labels are used.
    loc_med = r25.iloc[tr].groupby("locality_key")["monthly_asking_rent_inr"].median()
    glob_med = r25.iloc[tr]["monthly_asking_rent_inr"].median()
    r25["loc_enc"] = r25["locality_key"].map(loc_med).fillna(glob_med)
    r25["is_furn"] = (r25["furnishing"] == "Furnished").astype(float)
    r25["is_semi"] = (r25["furnishing"] == "Semi-Furnished").astype(float)
    r25["balconies_f"] = r25["balconies"].fillna(0)
    feats_r = ["bhk", "bathrooms", "balconies_f", "area_sqft_unspecified", "is_furn", "is_semi", "loc_enc"]
    Xr = r25[feats_r].values.astype(float)
    yr = r25["monthly_asking_rent_inr"].values.astype(float)
    mu_r, sd_r = Xr[tr].mean(0), Xr[tr].std(0) + 1e-8
    Xr_s = (Xr - mu_r) / sd_r

    base_r = np.full(len(te), yr[tr].mean())
    w_r = fit_ridge(Xr_s[tr], yr[tr], alpha=10.0)
    lr_r = pred_ridge(Xr_s[te], w_r)
    rf_r = FastRandomForestReg(n_estimators=30, max_depth=8, min_samples_leaf=5, seed=42).fit(Xr[tr], yr[tr]).predict(Xr[te])
    results["rental_prediction"] = {
        "n_train": int(len(tr)), "n_test": int(len(te)),
        "Baseline_Mean": reg_metrics(yr[te], base_r),
        "Linear_Regression": reg_metrics(yr[te], lr_r),
        "Random_Forest": reg_metrics(yr[te], rf_r),
    }

    # 2. PROPERTY SALE PRICE PREDICTION (sale_benchmark 2025, n=2400)
    s25 = pd.read_csv(f"{CSV_DIR}/sale_benchmark.csv").dropna(
        subset=["bhk", "bathrooms", "area_sqft_unspecified", "asking_price_inr", "locality_key"]
    ).copy()
    s25 = s25[(s25["asking_price_inr"] >= 15e5) & (s25["asking_price_inr"] <= 5e7) & (s25["area_sqft_unspecified"] <= 5000)]
    tr_s, te_s = train_test_split_idx(len(s25), 0.2, seed=42)
    loc_med_s = s25.iloc[tr_s].groupby("locality_key")["asking_price_inr"].median()
    glob_med_s = s25.iloc[tr_s]["asking_price_inr"].median()
    s25["loc_enc"] = s25["locality_key"].map(loc_med_s).fillna(glob_med_s)
    s25["rating_f"] = s25["rating"].fillna(s25.iloc[tr_s]["rating"].median())
    feats_s = ["bhk", "bathrooms", "area_sqft_unspecified", "rating_f", "loc_enc"]
    Xs = s25[feats_s].values.astype(float)
    ys = s25["asking_price_inr"].values.astype(float) / 1e5  # in Lakhs for readability
    mu_s, sd_s = Xs[tr_s].mean(0), Xs[tr_s].std(0) + 1e-8
    Xs_s = (Xs - mu_s) / sd_s

    base_s = np.full(len(te_s), ys[tr_s].mean())
    lr_s = pred_ridge(Xs_s[te_s], fit_ridge(Xs_s[tr_s], ys[tr_s], alpha=10.0))
    rf_s = FastRandomForestReg(n_estimators=30, max_depth=8, min_samples_leaf=5, seed=42).fit(Xs[tr_s], ys[tr_s]).predict(Xs[te_s])
    gb_s = FastGradientBoostingReg(n_estimators=40, lr=0.1, max_depth=4, min_samples_leaf=6, seed=42).fit(Xs[tr_s], ys[tr_s]).predict(Xs[te_s])
    results["sale_prediction_lakhs"] = {
        "n_train": int(len(tr_s)), "n_test": int(len(te_s)),
        "Baseline_Mean": reg_metrics(ys[te_s], base_s),
        "Linear_Regression": reg_metrics(ys[te_s], lr_s),
        "Random_Forest": reg_metrics(ys[te_s], rf_s),
        "Gradient_Boosting": reg_metrics(ys[te_s], gb_s),
    }

    # 3. LOCALITY SEGMENTATION (K-Means Clustering, K=4)
    loc_r = r25.groupby("locality_key").agg(
        locality=("locality", "first"),
        rent_count=("listing_id", "count"),
        median_rent=("monthly_asking_rent_inr", "median"),
        median_rent_psf=("rent_per_sqft", "median")
    )
    loc_s = s25.groupby("locality_key").agg(
        sale_count=("listing_id", "count"),
        median_sale_lakhs=("asking_price_inr", lambda x: np.median(x)/1e5),
        median_sale_psf=("asking_price_per_sqft", "median")
    )
    loc_df = loc_r.join(loc_s, how="inner").query("rent_count >= 5 and sale_count >= 5").dropna().reset_index()
    X_cl = loc_df[["median_rent", "median_sale_lakhs", "median_rent_psf", "rent_count"]].values.astype(float)
    X_cl_s = (X_cl - X_cl.mean(0)) / (X_cl.std(0) + 1e-8)
    # Random centroid initialization + up to 40 iterations
    K = 4
    c_rng = np.random.default_rng(42)
    centroids = X_cl_s[c_rng.choice(len(X_cl_s), K, replace=False)]
    for _ in range(40):
        dists = np.linalg.norm(X_cl_s[:, None, :] - centroids[None, :, :], axis=2)
        labels = np.argmin(dists, axis=1)
        new_c = np.array([X_cl_s[labels == k].mean(0) if np.any(labels == k) else centroids[k] for k in range(K)])
        if np.allclose(centroids, new_c):
            break
        centroids = new_c
    loc_df["cluster"] = labels
    # Order clusters by median_sale_lakhs
    cl_order = loc_df.groupby("cluster")["median_sale_lakhs"].mean().sort_values().index.tolist()
    tier_names = ["Value / Peripheral", "Mid-Market Growth", "IT-Hub Core", "Premium / Affluent"]
    cmap = {old: tier_names[i] for i, old in enumerate(cl_order)}
    loc_df["segment"] = loc_df["cluster"].map(cmap)
    seg_summary = loc_df.groupby("segment").agg(
        localities=("locality", "count"),
        avg_median_rent=("median_rent", "mean"),
        avg_median_sale_lakhs=("median_sale_lakhs", "mean"),
        sample_localities=("locality", lambda s: ", ".join(s.head(4)))
    ).round(0).reset_index()
    results["locality_segments"] = seg_summary.to_dict(orient="records")

    # 4. PRICING OUTLIER DETECTION (IQR vs Isolation-Path Forest in NumPy)
    X_out = r25[["area_sqft_unspecified", "monthly_asking_rent_inr", "rent_per_sqft"]].dropna().values
    # Isolation Forest: average path length across 40 random axis-aligned trees
    def iso_path_len(X, n_trees=40, max_depth=8, seed=42):
        r = np.random.default_rng(seed)
        n, p = X.shape
        depths = np.zeros(n)
        for _ in range(n_trees):
            sub_idx = r.choice(n, size=min(256, n), replace=False)
            def build(idx, d):
                if len(idx) <= 1 or d >= max_depth:
                    return d
                f = r.integers(0, p)
                lo, hi = X[idx, f].min(), X[idx, f].max()
                if lo == hi:
                    return d
                t = r.uniform(lo, hi)
                l = idx[X[idx, f] <= t]
                ri = idx[X[idx, f] > t]
                return (f, t, build(l, d + 1), build(ri, d + 1))
            tree = build(sub_idx, 0)
            for i in range(n):
                node = tree
                while isinstance(node, tuple):
                    f, t, l, ri = node
                    node = l if X[i, f] <= t else ri
                depths[i] += node
        return depths / n_trees

    avg_depth = iso_path_len(X_out)
    iso_thresh = np.quantile(avg_depth, 0.05)  # 5% contamination
    iso_outliers = int(np.sum(avg_depth <= iso_thresh))
    q1, q3 = np.quantile(X_out[:, 1], [0.25, 0.75])
    iqr_out = int(np.sum((X_out[:, 1] > q3 + 1.5 * (q3 - q1)) | (X_out[:, 1] < q1 - 1.5 * (q3 - q1))))
    results["outlier_detection_rent2025"] = {
        "n_evaluated": int(len(X_out)),
        "IQR_outliers": iqr_out,
        "IsolationForest_5pct_outliers": iso_outliers,
        "overlap_count": int(np.sum((avg_depth <= iso_thresh) & (X_out[:, 1] > q3 + 1.5 * (q3 - q1))))
    }

    # 5. MAHARERA COMPLETION EXTENSION CLASSIFICATION (Logistic Regression & Random Forest)
    rera = pd.read_csv(f"{CSV_DIR}/rera_projects.csv", low_memory=False)
    rera["reg_dt"] = pd.to_datetime(rera["registration_date"], errors="coerce")
    rera["orig_dt"] = pd.to_datetime(rera["original_completion"], errors="coerce")
    rera["prop_dt"] = pd.to_datetime(rera["proposed_completion"], errors="coerce")
    rm = rera.dropna(subset=["reg_dt", "orig_dt", "prop_dt", "taluka", "project_type"]).copy()
    rm["planned_days"] = (rm["orig_dt"] - rm["reg_dt"]).dt.days
    rm = rm[(rm["planned_days"] > 30) & (rm["planned_days"] < 5000)]
    rm["reg_year"] = rm["reg_dt"].dt.year
    rm["y_ext"] = (rm["prop_dt"] > rm["orig_dt"]).astype(int)
    tr_c, te_c = train_test_split_idx(len(rm), 0.2, seed=42)
    tal_rate = rm.iloc[tr_c].groupby("taluka")["y_ext"].mean()
    pt_rate = rm.iloc[tr_c].groupby("project_type")["y_ext"].mean()
    glob_rate = rm.iloc[tr_c]["y_ext"].mean()
    rm["tal_enc"] = rm["taluka"].map(tal_rate).fillna(glob_rate)
    rm["pt_enc"] = rm["project_type"].map(pt_rate).fillna(glob_rate)
    rm["has_units"] = rm["total_units"].notna().astype(float)
    Xc = rm[["reg_year", "planned_days", "tal_enc", "pt_enc", "has_units"]].values.astype(float)
    yc = rm["y_ext"].values.astype(int)
    mu_c, sd_c = Xc[tr_c].mean(0), Xc[tr_c].std(0) + 1e-8
    Xc_s = (Xc - mu_c) / sd_c

    # Logistic Regression via L-BFGS
    Xb_tr = np.column_stack([np.ones(len(tr_c)), Xc_s[tr_c]])
    Xb_te = np.column_stack([np.ones(len(te_c)), Xc_s[te_c]])
    def loss_fn(w):
        z = np.clip(Xb_tr @ w, -20, 20)
        p = 1 / (1 + np.exp(-z))
        return -np.mean(yc[tr_c] * np.log(p + 1e-9) + (1 - yc[tr_c]) * np.log(1 - p + 1e-9)) + 0.01 * np.sum(w[1:]**2)
    res_lr = minimize(loss_fn, np.zeros(Xb_tr.shape[1]), method="BFGS")
    prob_lr = 1 / (1 + np.exp(-np.clip(Xb_te @ res_lr.x, -20, 20)))
    pred_lr = (prob_lr >= 0.5).astype(int)

    # Random Forest probability classifier (regression trees on 0/1 target)
    prob_rf = FastRandomForestReg(n_estimators=25, max_depth=6, min_samples_leaf=20, seed=42).fit(Xc[tr_c], yc[tr_c].astype(float)).predict(Xc[te_c])
    pred_rf = (prob_rf >= 0.5).astype(int)

    def cls_metrics(y_true, y_pred, y_prob):
        acc = float(np.mean(y_true == y_pred))
        tp = np.sum((y_true == 1) & (y_pred == 1))
        fp = np.sum((y_true == 0) & (y_pred == 1))
        fn = np.sum((y_true == 1) & (y_pred == 0))
        f1 = float(2 * tp / (2 * tp + fp + fn)) if (2 * tp + fp + fn) > 0 else 0.0
        # Exact ROC-AUC via Mann-Whitney rank sum
        pos = y_prob[y_true == 1]
        neg = y_prob[y_true == 0]
        from scipy.stats import rankdata
        ranks = rankdata(np.concatenate([pos, neg]))
        auc = float((ranks[:len(pos)].sum() - len(pos)*(len(pos)+1)/2) / (len(pos)*len(neg)))
        return {"Accuracy": round(acc, 4), "F1": round(f1, 4), "ROC_AUC": round(auc, 4)}

    maj_cls = int(np.round(yc[tr_c].mean()))
    results["rera_extension_classification"] = {
        "n_train": int(len(tr_c)), "n_test": int(len(te_c)),
        "positive_rate": round(float(yc.mean()), 4),
        "Baseline_Majority": {"Accuracy": round(float(np.mean(yc[te_c] == maj_cls)), 4), "F1": 0.0 if maj_cls==0 else round(float(2*yc[te_c].mean()/(1+yc[te_c].mean())),4), "ROC_AUC": 0.5},
        "Logistic_Regression": cls_metrics(yc[te_c], pred_lr, prob_lr),
        "Random_Forest": cls_metrics(yc[te_c], pred_rf, prob_rf),
    }

    return results, loc_df

if __name__ == "__main__":
    res, loc_df = run_all_models()
    print(json.dumps(res, indent=2))
