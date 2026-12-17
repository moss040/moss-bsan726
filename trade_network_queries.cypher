// International trade network (2017) in Neo4j
// Countries are the nodes and trade between them is the relationship.

// Load the countries
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/KarAnalytics/InternationalTrade2017/main/country_names_with_info_and_latlong.csv' AS row
WITH row WHERE row.Id IS NOT NULL
MERGE (c:Country {ID: row.Id})
SET c.Country = row.Country, c.Continent = row.Continent, c.Population = toInteger(row.Population);

// Load the trade links (run this only once)
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/KarAnalytics/InternationalTrade2017/main/edges_trade_2017_simple.csv' AS row
MATCH (c1:Country {ID: row.Source})
MATCH (c2:Country {ID: row.Target})
CREATE (c1)-[rel:TRADE {YearOfTrade: toInteger(row.Year),
TotalExportValue: toFloat(row.export_val),
TotalImportValue: toFloat(row.import_val) }]->(c2);

// How many countries are there?
MATCH (c:Country)
RETURN count(c);

// How many trade links are there?
MATCH (c)-[r:TRADE]->(d)
RETURN count(r) AS No_of_relationships;

// Which African countries have more than 50 million people?
MATCH (c:Country)
WHERE c.Continent = 'Africa' AND c.Population > 50000000
RETURN c.Country AS Country, c.Population AS Population
ORDER BY Population DESC;

// Which continents export the most, in billions of dollars?
MATCH (c1:Country)-[r:TRADE]->(c2:Country)
RETURN c1.Continent AS Continent,
       ROUND(sum(r.TotalExportValue)/1000000000, 2) AS Exports_in_billions
ORDER BY Exports_in_billions DESC;

// Who are Germany's 10 biggest export markets?
MATCH (c1:Country)-[r:TRADE]->(c2:Country)
WHERE c1.Country = 'Germany'
RETURN c2.Country AS Importer,
       ROUND(r.TotalExportValue/1000000000, 2) AS Exports_in_billions
ORDER BY Exports_in_billions DESC
LIMIT 10;

// Which South American countries import from Japan?
MATCH (c1:Country)-[r:TRADE]->(c2:Country)
WHERE c1.Country = 'Japan' AND c2.Continent = 'South America'
RETURN c1.Country AS Exporter,
       count(c2) AS Number_of_countries,
       COLLECT(c2.Country) AS South_American_importers;

// Which South American countries import from both Brazil and Argentina?
MATCH (b:Country)-[:TRADE]->(c:Country)<-[:TRADE]-(a:Country)
WHERE b.Country = 'Brazil'
  AND a.Country = 'Argentina'
  AND c.Continent = 'South America'
RETURN DISTINCT c.Country AS Importer
ORDER BY Importer;

// List the property names, which helps when a query runs but returns 0
CALL db.propertyKeys();

// How many countries import from the United States?
MATCH (c1:Country)-[r:TRADE]->(c2:Country)
WHERE c1.Country = 'United States'
RETURN count(DISTINCT c2.Country) AS Countries_importing_from_USA;

// Total United States exports, in billions of dollars
MATCH (c1:Country)-[r:TRADE]->(c2:Country)
WHERE c1.Country = 'United States'
RETURN ROUND(sum(r.TotalExportValue)/1000000000, 2) AS USA_exports_in_billions;
