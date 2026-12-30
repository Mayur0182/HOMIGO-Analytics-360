// ============================================================================
// HOMIGO Intelligence — Power Query (M) Transformation Scripts
// Paste into Power BI Desktop > Transform Data > Advanced Editor
// ============================================================================

// 1. sale_listings (from cleaned_csvs/sale_listings.csv)
let
    Source = Csv.Document(File.Contents("cleaned_csvs\sale_listings.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    TypedCols = Table.TransformColumnTypes(PromotedHeaders, {
        {"listing_id", type text}, {"source_id", type text}, {"source_row", Int64.Type},
        {"locality", type text}, {"locality_key", type text}, {"bhk", Int64.Type},
        {"bathrooms", Int64.Type}, {"balconies", Int64.Type},
        {"carpet_sqft", type number}, {"super_sqft", type number},
        {"asking_price_inr", Currency.Type}, {"asking_price_per_carpet_sqft", Currency.Type},
        {"furnishing", type text}, {"status", type text}, {"transaction_type", type text}
    }),
    AddedPriceTier = Table.AddColumn(TypedCols, "price_tier", each
        if [asking_price_inr] = null then "Unknown"
        else if [asking_price_inr] < 5000000 then "Budget (<50L)"
        else if [asking_price_inr] < 10000000 then "Mid-Market (50L-1Cr)"
        else if [asking_price_inr] < 20000000 then "Upper-Mid (1Cr-2Cr)"
        else "Luxury (2Cr+)", type text)
in
    AddedPriceTier

// 2. rera_projects (from cleaned_csvs/rera_projects.csv)
let
    Source = Csv.Document(File.Contents("cleaned_csvs\rera_projects.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    TypedCols = Table.TransformColumnTypes(PromotedHeaders, {
        {"rera_id", type text}, {"source_id", type text}, {"project_name", type text},
        {"promoter_name", type text}, {"project_type", type text}, {"status", type text},
        {"taluka", type text}, {"pincode", type text},
        {"registration_date", type date}, {"original_completion", type date},
        {"proposed_completion", type date}, {"total_units", Int64.Type}
    }),
    AddedExtensionFlag = Table.AddColumn(TypedCols, "is_extended", each
        if [original_completion] <> null and [proposed_completion] <> null and [proposed_completion] > [original_completion]
        then "Extended" else "On-Schedule / NA", type text),
    AddedRegYear = Table.AddColumn(AddedExtensionFlag, "reg_year", each Date.Year([registration_date]), Int64.Type)
in
    AddedRegYear
