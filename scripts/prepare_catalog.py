"""Prepare a small H&M demo catalog; does not connect to the database.

Usage: python scripts/prepare_catalog.py --articles PATH --images PATH
"""
import argparse
import collections
import csv
import json
import random
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
GROUPS = {
    'Men': ('Menswear', ['T-shirt', 'Shirt', 'Sweater', 'Hoodie', 'Trousers',
                        'Jacket', 'Coat', 'Shorts', 'Polo shirt', 'Blazer']),
    'Women': ('Ladieswear', ['T-shirt', 'Blouse', 'Sweater', 'Cardigan', 'Trousers',
                           'Jacket', 'Coat', 'Shorts', 'Dress', 'Skirt']),
}
PRICES = {'T-shirt': '19.99', 'Shirt': '34.99', 'Blouse': '29.99',
          'Sweater': '39.99', 'Hoodie': '39.99', 'Cardigan': '39.99',
          'Trousers': '44.99', 'Jacket': '69.99', 'Coat': '89.99',
          'Shorts': '24.99', 'Polo shirt': '29.99', 'Blazer': '79.99',
          'Dress': '49.99', 'Skirt': '29.99'}


def quote(value):
    return "'" + str(value).replace("'", "''") + "'"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--articles', required=True, type=Path)
    parser.add_argument('--images', required=True, type=Path)
    args = parser.parse_args()
    with args.articles.open(encoding='utf-8-sig', newline='') as source:
        articles = list(csv.DictReader(source))
    output = ROOT / 'catalog'
    pictures = ROOT / 'src/main/resources/static/images/catalog'
    selected = []
    used = set()
    rng = random.Random(424)
    with zipfile.ZipFile(args.images) as archive:
        names = set(archive.namelist())
        for department, (group, types) in GROUPS.items():
            for kind in types:
                candidates = [r for r in articles if r['index_group_name'] == group
                              and r['product_type_name'] == kind]
                rng.shuffle(candidates)
                chosen = []
                for row in candidates:
                    article = row['article_id']
                    member = f'{article[:3]}/{article}.jpg'
                    # Select distinct styles rather than many colors of one style.
                    if row['product_code'] in used or member not in names:
                        continue
                    chosen.append((row, member))
                    used.add(row['product_code'])
                    if len(chosen) == 15:
                        break
                if len(chosen) != 15:
                    raise ValueError(f'Not enough matched articles for {department}/{kind}')
                selected.extend((department, kind, row, member) for row, member in chosen)
        assert len(selected) == 300
        pictures.mkdir(parents=True, exist_ok=True)
        for _, _, row, member in selected:
            data = archive.read(member)  # Also verifies the extracted entry's CRC.
            if not data.startswith(b'\xff\xd8'):
                raise ValueError(f'Not a JPEG: {member}')
            (pictures / f"{row['article_id']}.jpg").write_bytes(data)

    output.mkdir(exist_ok=True)
    sql = ['-- H&M sample: 300 products, 900 demo variants. Prices/sizes/stock are synthetic.',
           '-- Existing records are preserved. Reruns skip imported articles by SKU.',
           'BEGIN;', 'SET LOCAL standard_conforming_strings = on;',
           'DO $catalog$ DECLARE category_key integer; product_key integer; variant_key integer; BEGIN']
    manifest = []
    for department, kind, row, _ in selected:
        article = row['article_id']
        category = f'{department} - {kind}'
        image = f'/images/catalog/{article}.jpg'
        prefix = f'HM-{article}-'
        sql += [f'IF NOT EXISTS (SELECT 1 FROM public."ProductVariant" WHERE sku IN ({", ".join(quote(prefix+s) for s in ["S", "M", "L"])})) THEN',
                f'INSERT INTO public."Categories" (category_name) VALUES ({quote(category)}) ON CONFLICT (category_name) DO NOTHING;',
                f'SELECT category_id INTO category_key FROM public."Categories" WHERE category_name = {quote(category)};',
                'INSERT INTO public."Product" (category_id, name, description, price, image_url, active)',
                f'VALUES (category_key, {quote(row["prod_name"])}, {quote(row["detail_desc"])}, {PRICES[kind]}, {quote(image)}, true) RETURNING product_id INTO product_key;']
        for size, stock in [('S', 8), ('M', 12), ('L', 6)]:
            sql += ['INSERT INTO public."ProductVariant" (product_id, size, color, sku)',
                    f'VALUES (product_key, {quote(size)}, {quote(row["colour_group_name"])}, {quote(prefix+size)}) RETURNING variant_id INTO variant_key;',
                    'INSERT INTO public."WarehouseInventory" (variant_id, quantity_available, minimum_stock)',
                    f'VALUES (variant_key, {stock}, 3);']
        sql.append('END IF;')
        manifest.append({'article_id': article, 'department': department, 'category': category,
                         'name': row['prod_name'], 'color': row['colour_group_name'],
                         'demo_price': PRICES[kind], 'image': image})
    sql += ['END $catalog$;', 'COMMIT;',
            'SELECT COUNT(DISTINCT product_id) AS imported_products, COUNT(*) AS imported_variants',
            'FROM public."ProductVariant" WHERE sku LIKE \'HM-%\';']
    (output / 'import-catalog.sql').write_text('\n'.join(sql) + '\n', encoding='utf-8')
    (output / 'selection.json').write_text(json.dumps(manifest, indent=2, ensure_ascii=False), encoding='utf-8')
    print(json.dumps({'products': len(manifest), 'variants': len(manifest)*3,
                      'departments': dict(collections.Counter(r['department'] for r in manifest)),
                      'categories': len(set(r['category'] for r in manifest)),
                      'image_bytes': sum((pictures / f"{r['article_id']}.jpg").stat().st_size for r in manifest)}, indent=2))


if __name__ == '__main__':
    main()
