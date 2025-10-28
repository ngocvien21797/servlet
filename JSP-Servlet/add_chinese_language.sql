-- Script to add Chinese language support to the database
-- Run this script in your MySQL database

-- Check if Chinese language already exists
SELECT * FROM Language WHERE LanguageID = 'zh';

-- Insert Chinese language if it doesn't exist
INSERT IGNORE INTO Language (LanguageID, Language) VALUES ('zh', '中文');

-- Verify the insertion
SELECT * FROM Language ORDER BY Language;

-- Optional: Add some sample product category translations in Chinese
-- (This assumes you have product categories in your database)

-- Example: Add Chinese translations for existing product categories
-- You may need to adjust the ProductCategoryID values based on your actual data
INSERT IGNORE INTO ProductCategoryTranslation (ProductCategoryID, LanguageID, CategoryName) 
SELECT 
    pc.ProductCategoryID,
    'zh',
    CASE 
        WHEN pc.ProductCategoryID = 1 THEN '电子产品'
        WHEN pc.ProductCategoryID = 2 THEN '服装'
        WHEN pc.ProductCategoryID = 3 THEN '书籍'
        WHEN pc.ProductCategoryID = 4 THEN '家居用品'
        ELSE CONCAT('类别', pc.ProductCategoryID)
    END
FROM ProductCategory pc
WHERE NOT EXISTS (
    SELECT 1 FROM ProductCategoryTranslation pct 
    WHERE pct.ProductCategoryID = pc.ProductCategoryID 
    AND pct.LanguageID = 'zh'
);

-- Show all languages now available
SELECT 'Available Languages:' as Info;
SELECT LanguageID, Language FROM Language ORDER BY Language;
