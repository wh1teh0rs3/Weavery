# Weavery demo catalog

Source: H&M Personalized Fashion Recommendations competition, articles.csv and
images archive: https://www.kaggle.com/competitions/h-and-m-personalized-fashion-recommendations/data

The selection contains 300 distinct product styles: 150 Menswear and 150
Ladieswear articles, across 20 combined department/type categories. Each category
contains 15 products. Names, descriptions, colors, and images come from the data.
selection.json records the article IDs and mappings for attribution and review.

Prices, S/M/L sizes, and stock are synthetic school-project data, not H&M offers
or verified size availability. Each product uses one article/color and one image.
Each size has a unique HM-{article_id}-{size} SKU. Starting stocks are 8/12/6,
with minimum stock 3. No customer or transaction data is imported.

## Import in pgAdmin

1. Back up your existing local database before importing.
2. Open the Query Tool for weavery_db.
3. Open import-catalog.sql and execute the whole file, including BEGIN/COMMIT.
4. The final query should report 300 imported_products and 900 imported_variants.
5. If execution fails, run ROLLBACK; and inspect the error before trying again.

The import generates IDs through existing database identities and never deletes
or updates existing products, customers, orders, or stock. Whole-script reruns
skip articles when any of their three reserved SKUs already exists; they do not
reset inventory or repair partially imported articles. Do not run it concurrently.

Images are served from /images/catalog/{article_id}.jpg. The application still
needs pagination and category filtering to browse beyond its first 20 results.

## Regenerate

From the project root, run Python 3 with the standard library only:

    python scripts/prepare_catalog.py --articles "PATH_TO_ARTICLES_CSV" --images "PATH_TO_IMAGES_ZIP"

This prepares files only; it does not connect to PostgreSQL. Keep the original
CSV and 28 GB archive outside Git. Review the competition terms for permitted
use and redistribution of source imagery before publishing the project assets.
