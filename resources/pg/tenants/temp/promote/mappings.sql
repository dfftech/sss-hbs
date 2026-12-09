TRUNCATE TABLE mappings;

-- Identifiers
INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.id', 'product', 'id', 'item_id', TRUE, NULL, 'Catalog item ID from {{item_id}}, used as the product primary key')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.item_number', 'product', 'item_number', 'hh_item_number', FALSE, NULL, 'Store item number from {{hh_item_number}}, e.g. 1010-004')
ON CONFLICT (id) DO NOTHING;

-- Name and description
INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.name_lang.en-US', 'product', 'name_lang.en-US', 'product_name', TRUE, NULL, 'Product name in English from {{product_name}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.name_lang.fr-CA', 'product', 'name_lang.fr-CA', 'product_name_fr', FALSE, NULL, 'Product name in French from {{product_name}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.description_lang.en-US', 'product', 'description_lang.en-US', NULL, FALSE, ARRAY['[data.extended_description_en, data.marketing_description_en].filter(Boolean).join("\n\n") || null'], 'English description combining {{extended_description_en}} and {{marketing_description_en}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.description_lang.fr-CA', 'product', 'description_lang.fr-CA', NULL, FALSE, ARRAY['[data.extended_description_fr, data.marketing_description_fr].filter(Boolean).join("\n\n") || null'], 'French description combining {{extended_description_fr}} and {{marketing_description_fr}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.summary_lang.en-US', 'product', 'summary_lang.en-US', 'search_text_en', FALSE, NULL, 'English description combining {{search_text_en}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.summary_lang.fr-CA', 'product', 'summary_lang.fr-CA', 'search_text_fr', FALSE, NULL, 'French description combining {{search_text_fr}}')
ON CONFLICT (id) DO NOTHING;

-- Hierarchy
INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.category_code', 'product', 'category_code', NULL, FALSE, ARRAY['[data.category_code, data.department_code].filter(Boolean).join("-") || null'], 'Category code combining {{category_code}} and {{department_code}}, e.g. 246-119')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.category_name', 'product', 'category_name', NULL, FALSE, ARRAY['[data.category_name, data.department_name].filter(Boolean).join("-") || null'], 'Category combining {{category_name}} and {{department_name}}, e.g. WORKSHOP ORG-TOOLS, HAND')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.type', 'product', 'type', 'product_class_name', FALSE, NULL, 'Product type from {{product_class_name}}, e.g. TOOL BELTS&ACC')
ON CONFLICT (id) DO NOTHING;

-- Media and links
INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.image_url', 'product', 'image_url', 'image_url', FALSE, NULL, 'Product image URL from {{image_url}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.purchase_link', 'product', 'purchase_link', 'purchase_link', FALSE, NULL, 'Purchase link URL from {{purchase_link}}')
ON CONFLICT (id) DO NOTHING;

-- Variant: text people read (by language)
INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.material.en-US', 'product', 'variant.material.en-US', 'material', FALSE, NULL, 'Material in English from {{material}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.colour_family.en-US', 'product', 'variant.colour_family.en-US', 'colour_family', FALSE, NULL, 'Colour family in English from {{colour_family}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.colour_name.en-US', 'product', 'variant.colour_name.en-US', 'colour_name', FALSE, NULL, 'Colour name in English from {{colour_name}}')
ON CONFLICT (id) DO NOTHING;

-- Variant: sizes and plain values
INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.nominal_size', 'product', 'variant.nominal_size', 'nominal_size', FALSE, NULL, 'Nominal size from {{nominal_size}}, e.g. 2x4')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.actual_dimensions', 'product', 'variant.actual_dimensions', 'actual_dimensions', FALSE, NULL, 'Actual dimensions from {{actual_dimensions}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.moisture', 'product', 'variant.moisture', 'moisture', FALSE, NULL, 'Moisture grade from {{moisture}}, e.g. KD')
ON CONFLICT (id) DO NOTHING;

-- Variant: numbers and flags (converted from CSV text)
INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.height', 'product', 'variant.height', 'height', FALSE, ARRAY['data.height ? Number(data.height) : null'], 'Height as a number from {{height}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.length', 'product', 'variant.length', 'length', FALSE, ARRAY['data.length ? Number(data.length) : null'], 'Length as a number from {{length}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.width', 'product', 'variant.width', 'width', FALSE, ARRAY['data.width ? Number(data.width) : null'], 'Width as a number from {{width}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.board_feet', 'product', 'variant.board_feet', 'board_feet', FALSE, ARRAY['data.board_feet ? Number(data.board_feet) : null'], 'Board feet as a number from {{board_feet}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.variant.treated', 'product', 'variant.treated', 'treated', FALSE, ARRAY['data.treated ? ["Y","YES","TRUE","1"].includes(String(data.treated).trim().toUpperCase()) : null'], 'Whether the lumber is treated, from {{treated}}')
ON CONFLICT (id) DO NOTHING;

INSERT INTO mappings (id, type, entity_field, input_field, is_required, compute, ai_summary)
VALUES ('product.is_shared', 'product', 'is_shared', NULL, FALSE, ARRAY['false'], 'Shared with all branches (HEAD_OFFICE only); constant false for now, set from a CSV column via {{is_shared}} later')
ON CONFLICT (id) DO NOTHING;
