-- Script to check and add missing languages to the database
-- This script will ensure all supported languages are available

-- Check current languages
SELECT 'Current Languages in Database:' as Info;
SELECT LanguageID, Language FROM Language ORDER BY Language;

-- Add Vietnamese if missing
INSERT IGNORE INTO Language (LanguageID, Language) VALUES ('vi', 'Tiếng Việt');

-- Add English if missing  
INSERT IGNORE INTO Language (LanguageID, Language) VALUES ('en', 'English');

-- Add French if missing
INSERT IGNORE INTO Language (LanguageID, Language) VALUES ('fr', 'Français');

-- Add German if missing
INSERT IGNORE INTO Language (LanguageID, Language) VALUES ('de', 'Deutsch');

-- Add Japanese if missing
INSERT IGNORE INTO Language (LanguageID, Language) VALUES ('ja', '日本語');

-- Add Chinese if missing
INSERT IGNORE INTO Language (LanguageID, Language) VALUES ('zh', '中文');

-- Show final result
SELECT 'Final Languages Available:' as Info;
SELECT LanguageID, Language FROM Language ORDER BY Language;

-- Optional: Add some sample product category translations
-- This will add Chinese translations for existing categories
INSERT IGNORE INTO ProductCategoryTranslation (ProductCategoryID, LanguageID, CategoryName) 
SELECT 
    pc.ProductCategoryID,
    'zh',
    CASE 
        WHEN pc.ProductCategoryID = 1 THEN '电子产品'
        WHEN pc.ProductCategoryID = 2 THEN '服装'
        WHEN pc.ProductCategoryID = 3 THEN '书籍'
        WHEN pc.ProductCategoryID = 4 THEN '家居用品'
        WHEN pc.ProductCategoryID = 5 THEN '运动用品'
        ELSE CONCAT('类别', pc.ProductCategoryID)
    END
FROM ProductCategory pc
WHERE NOT EXISTS (
    SELECT 1 FROM ProductCategoryTranslation pct 
    WHERE pct.ProductCategoryID = pc.ProductCategoryID 
    AND pct.LanguageID = 'zh'
);

-- Show category translations
SELECT 'Product Category Translations:' as Info;
SELECT pct.ProductCategoryID, pct.LanguageID, pct.CategoryName 
FROM ProductCategoryTranslation pct 
ORDER BY pct.ProductCategoryID, pct.LanguageID;
