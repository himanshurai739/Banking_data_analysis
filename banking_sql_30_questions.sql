-- =====================================================
-- BANKING DATA SQL ANALYSIS
-- 30 BASIC & INTERMEDIATE SQL QUESTIONS
-- Database: MySQL 8+
-- =====================================================

-- =====================================================
-- DATASET / TABLE INFORMATION
-- =====================================================
--
-- Source files provided: banking-clients.csv, banking-realtionships.csv,
--                         gender.csv, investment-advisiors.csv
--
-- TABLE 1: banking_clients   (3000 rows, 25 columns)  -- primary fact table
--   ClientID                 VARCHAR(20)   -- e.g. 'IND81288' (NOTE: not unique -- 3000 rows but only 2940 distinct ClientID values, i.e. 60 rows share an ID with a different name; treat as a regular attribute, not a primary key)
--   Name                     VARCHAR(100)
--   Age                      INT           -- range 17-85
--   LocationID               INT
--   JoinedBank                DATE(as text)-- format DD-MM-YYYY, e.g. '06-05-2019'
--   BankingContact           VARCHAR(100)
--   Nationality              VARCHAR(30)   -- African, American, Asian, Australian, European
--   Occupation               VARCHAR(100)
--   FeeStructure             VARCHAR(10)   -- High, Mid, Low
--   LoyaltyClassification    VARCHAR(20)   -- Jade, Silver, Gold, Platinum
--   EstimatedIncome          DECIMAL(12,2) -- range 15,919.48 - 522,330.26
--   SuperannuationSavings    DECIMAL(12,2)
--   AmountOfCreditCards      INT
--   CreditCardBalance        DECIMAL(12,2)
--   BankLoans                DECIMAL(12,2)
--   BankDeposits             DECIMAL(12,2) -- range 0 - 3,890,598.08
--   CheckingAccounts         DECIMAL(12,2)
--   SavingAccounts           DECIMAL(12,2)
--   ForeignCurrencyAccount   DECIMAL(12,2)
--   BusinessLending          DECIMAL(12,2)
--   PropertiesOwned          INT           -- range 0-3
--   RiskWeighting            INT           -- range 1-5
--   BRId                     INT           -- FK -> banking_relationships.BRId
--   GenderId                 INT           -- FK -> gender.GenderId
--   IAId                     INT           -- FK -> investment_advisors.IAId
--
-- TABLE 2: banking_relationships (4 rows)
--   BRId INT PRIMARY KEY, BankingRelationship VARCHAR(30)
--   Values: 1-Retail, 2-Institutional, 3-Private Bank, 4-Commercial
--
-- TABLE 3: gender (2 rows)
--   GenderId INT PRIMARY KEY, Gender VARCHAR(10)
--   Values: 1-Male, 2-Female
--
-- TABLE 4: investment_advisors (22 rows)
--   IAId INT PRIMARY KEY, InvestmentAdvisor VARCHAR(100)
--
-- RELATIONSHIPS:
--   banking_clients.BRId     -> banking_relationships.BRId
--   banking_clients.GenderId -> gender.GenderId
--   banking_clients.IAId     -> investment_advisors.IAId
--
-- DATA QUALITY NOTES:
--   * No NULL values found in any column of banking_clients.
--   * ClientID is NOT unique (2940 distinct values across 3000 rows).
--   * No duplicate full rows found.
--
-- All queries below were executed against the actual dataset and results
-- were captured directly from query output (no fabricated values).

-- =====================================================
-- QUESTION 01
-- =====================================================

-- Question:
-- How many total clients are present in the dataset?

SELECT COUNT(*) AS total_clients
FROM banking_clients;

-- Result:
-- total_clients
-- 3000


-- =====================================================
-- QUESTION 02
-- =====================================================

-- Question:
-- What are the distinct nationalities present in the dataset?

SELECT DISTINCT Nationality
FROM banking_clients
ORDER BY Nationality;

-- Result:
-- Nationality
-- African
-- American
-- Asian
-- Australian
-- European


-- =====================================================
-- QUESTION 03
-- =====================================================

-- Question:
-- What are the top 10 clients by estimated income?

SELECT ClientID, Name, EstimatedIncome
FROM banking_clients
ORDER BY EstimatedIncome DESC
LIMIT 10;

-- Result:
-- ClientID  | Name              | EstimatedIncome
-- IND86610  | Tammy Pierce      | 522330.26
-- IND70814  | Theresa Cooper    | 521159.98
-- IND48208  | Jerry Mitchell    | 520328.35
-- IND17839  | Larry Gibson      | 520192.44
-- IND47563  | Alice Marshall    | 514809.57
-- IND85022  | Carolyn Wagner    | 514507.79
-- IND91720  | Harry Gibson      | 513292.88
-- IND96715  | Gary King         | 512987.80
-- IND62941  | Joshua Gibson     | 511043.93
-- IND96098  | Eric Sullivan     | 510066.30


-- =====================================================
-- QUESTION 04
-- =====================================================

-- Question:
-- How many clients have a 'High' fee structure?

SELECT COUNT(*) AS high_fee_clients
FROM banking_clients
WHERE FeeStructure = 'High';

-- Result:
-- high_fee_clients
-- 1476


-- =====================================================
-- QUESTION 05
-- =====================================================

-- Question:
-- Which clients are older than 60 years? (showing top 10 by age)

SELECT ClientID, Name, Age, Nationality
FROM banking_clients
WHERE Age > 60
ORDER BY Age DESC
LIMIT 10;

-- Result:
-- ClientID  | Name               | Age | Nationality
-- IND85541  | Alan Bennett       | 85  | African
-- IND85411  | Jack Morrison      | 85  | Asian
-- IND67594  | Christina Alvarez  | 85  | European
-- IND99234  | Diana Meyer        | 85  | European
-- IND92575  | Bobby Warren       | 85  | Asian
-- IND29416  | Sharon Cook        | 85  | European
-- IND39354  | William Hart       | 85  | American
-- IND26303  | Annie Collins      | 85  | European
-- IND65968  | Nicholas Kelly     | 85  | European
-- IND19265  | Dorothy Reyes      | 85  | Asian
-- (result truncated -- more rows exist beyond age 60)


-- =====================================================
-- QUESTION 06
-- =====================================================

-- Question:
-- What is the average estimated income across all clients?

SELECT ROUND(AVG(EstimatedIncome), 2) AS avg_estimated_income
FROM banking_clients;

-- Result:
-- avg_estimated_income
-- 171305.03


-- =====================================================
-- QUESTION 07
-- =====================================================

-- Question:
-- What are the minimum and maximum bank deposit values in the dataset?

SELECT MIN(BankDeposits) AS min_deposits, MAX(BankDeposits) AS max_deposits
FROM banking_clients;

-- Result:
-- min_deposits | max_deposits
-- 0.00         | 3890598.08


-- =====================================================
-- QUESTION 08
-- =====================================================

-- Question:
-- How many clients currently have zero bank loans?

SELECT COUNT(*) AS clients_with_no_loans
FROM banking_clients
WHERE BankLoans = 0;

-- Result:
-- clients_with_no_loans
-- 27


-- =====================================================
-- QUESTION 09
-- =====================================================

-- Question:
-- How many clients fall into each loyalty classification?

SELECT LoyaltyClassification, COUNT(*) AS num_clients
FROM banking_clients
GROUP BY LoyaltyClassification
ORDER BY num_clients DESC;

-- Result:
-- LoyaltyClassification | num_clients
-- Jade                  | 1331
-- Silver                | 767
-- Gold                  | 585
-- Platinum              | 317


-- =====================================================
-- QUESTION 10
-- =====================================================

-- Question:
-- What is the total value of bank deposits held across all clients?

SELECT SUM(BankDeposits) AS total_deposits
FROM banking_clients;

-- Result:
-- total_deposits
-- 2014680581.77


-- =====================================================
-- QUESTION 11
-- =====================================================

-- Question:
-- Which clients are between 25 and 35 years old? (showing first 10)

SELECT ClientID, Name, Age, EstimatedIncome
FROM banking_clients
WHERE Age BETWEEN 25 AND 35
ORDER BY Age
LIMIT 10;

-- Result:
-- ClientID  | Name              | Age | EstimatedIncome
-- IND18649  | Norma Perez       | 25  | 158091.86
-- IND48116  | Lawrence Gibson   | 25  | 447928.06
-- IND60176  | Eugene Ryan       | 25  | 113118.57
-- IND64186  | Timothy Austin    | 25  | 155456.35
-- IND80931  | Juan Griffin      | 25  | 91923.17
-- IND95108  | Henry Little      | 25  | 54339.87
-- IND17053  | Thomas Evans      | 25  | 84045.31
-- IND99321  | Mary Jenkins      | 25  | 101280.40
-- IND13395  | Kenneth Clark     | 25  | 364513.86
-- IND87901  | Justin Alvarez    | 25  | 28916.56
-- (result truncated -- more rows exist in the 25-35 age range)


-- =====================================================
-- QUESTION 12
-- =====================================================

-- Question:
-- How many clients have a NULL (missing) estimated income value?

SELECT COUNT(*) AS null_income_clients
FROM banking_clients
WHERE EstimatedIncome IS NULL;

-- Result:
-- null_income_clients
-- 0


-- =====================================================
-- QUESTION 13
-- =====================================================

-- Question:
-- How many clients fall under each fee structure, and what is the average
-- estimated income for each?

SELECT FeeStructure, COUNT(*) AS num_clients, ROUND(AVG(EstimatedIncome), 2) AS avg_income
FROM banking_clients
GROUP BY FeeStructure
ORDER BY num_clients DESC;

-- Result:
-- FeeStructure | num_clients | avg_income
-- High         | 1476        | 171985.28
-- Mid          | 962         | 170092.58
-- Low          | 562         | 171593.88


-- =====================================================
-- QUESTION 14
-- =====================================================

-- Question:
-- Which Asian clients have an estimated income above 300,000? (top 10 by income)

SELECT ClientID, Name, Nationality, EstimatedIncome
FROM banking_clients
WHERE Nationality = 'Asian' AND EstimatedIncome > 300000
ORDER BY EstimatedIncome DESC
LIMIT 10;

-- Result:
-- ClientID  | Name           | Nationality | EstimatedIncome
-- IND86610  | Tammy Pierce   | Asian       | 522330.26
-- IND98826  | Marie Fuller   | Asian       | 506206.08
-- IND98618  | Maria Clark    | Asian       | 502309.08
-- IND72578  | Raymond King   | Asian       | 502062.25
-- IND79409  | Timothy Hunter | Asian       | 483509.98
-- IND13368  | Anne Hill      | Asian       | 472444.70
-- IND31075  | Terry Fox      | Asian       | 471737.72
-- IND35208  | Earl Wagner    | Asian       | 470262.68
-- IND98387  | Dorothy Reed   | Asian       | 468818.09
-- IND64905  | Angela Pierce  | Asian       | 467025.80
-- (result truncated -- more rows meet this condition)


-- =====================================================
-- QUESTION 15
-- =====================================================

-- Question:
-- How many clients belong to each banking relationship code (BRId)?

SELECT BRId, COUNT(*) AS num_clients
FROM banking_clients
GROUP BY BRId
ORDER BY BRId;

-- Result:
-- BRId | num_clients
-- 1    | 660
-- 2    | 495
-- 3    | 1352
-- 4    | 493


-- =====================================================
-- QUESTION 16
-- =====================================================

-- Question:
-- Using the banking_relationships lookup table, how many clients fall under
-- each named banking relationship?

SELECT br.BankingRelationship, COUNT(*) AS num_clients
FROM banking_clients bc
JOIN banking_relationships br ON bc.BRId = br.BRId
GROUP BY br.BankingRelationship
ORDER BY num_clients DESC;

-- Result:
-- BankingRelationship | num_clients
-- Private Bank        | 1352
-- Retail              | 660
-- Institutional       | 495
-- Commercial          | 493


-- =====================================================
-- QUESTION 17
-- =====================================================

-- Question:
-- What is the average bank deposit amount for each gender?

SELECT g.Gender, ROUND(AVG(bc.BankDeposits), 2) AS avg_deposits
FROM banking_clients bc
JOIN gender g ON bc.GenderId = g.GenderId
GROUP BY g.Gender;

-- Result:
-- Gender | avg_deposits
-- Female | 673728.25
-- Male   | 669357.17


-- =====================================================
-- QUESTION 18
-- =====================================================

-- Question:
-- Which investment advisors manage the most clients? (top 10)

SELECT ia.InvestmentAdvisor, COUNT(*) AS num_clients
FROM banking_clients bc
JOIN investment_advisors ia ON bc.IAId = ia.IAId
GROUP BY ia.InvestmentAdvisor
ORDER BY num_clients DESC
LIMIT 10;

-- Result:
-- InvestmentAdvisor | num_clients
-- Victor Dean       | 177
-- Joe Carroll       | 177
-- Jeremy Porter     | 177
-- Ernest Knight     | 177
-- Eric Shaw         | 177
-- Victor Gutierrez  | 176
-- Steve Sanchez     | 176
-- Peter Castillo    | 176
-- Nicholas Ward     | 176
-- Lawrence Sanchez  | 176


-- =====================================================
-- QUESTION 19
-- =====================================================

-- Question:
-- Which banking relationships have more than 500 clients?

SELECT br.BankingRelationship, COUNT(*) AS num_clients
FROM banking_clients bc
JOIN banking_relationships br ON bc.BRId = br.BRId
GROUP BY br.BankingRelationship
HAVING COUNT(*) > 500
ORDER BY num_clients DESC;

-- Result:
-- BankingRelationship | num_clients
-- Private Bank        | 1352
-- Retail              | 660


-- =====================================================
-- QUESTION 20
-- =====================================================

-- Question:
-- Classify each client into an income band (Low Income: below 100,000;
-- Mid Income: 100,000-300,000; High Income: above 300,000), and show how
-- many clients fall into each band.

SELECT
  CASE
    WHEN EstimatedIncome < 100000 THEN 'Low Income'
    WHEN EstimatedIncome BETWEEN 100000 AND 300000 THEN 'Mid Income'
    ELSE 'High Income'
  END AS income_band,
  COUNT(*) AS num_clients
FROM banking_clients
GROUP BY income_band
ORDER BY num_clients DESC;

-- Result:
-- income_band | num_clients
-- Mid Income  | 1517
-- Low Income  | 1027
-- High Income | 456


-- =====================================================
-- QUESTION 21
-- =====================================================

-- Question:
-- How many clients have an estimated income above the overall average
-- estimated income, and who are the top 10 among them?

SELECT COUNT(*) AS above_avg_income_clients
FROM banking_clients
WHERE EstimatedIncome > (SELECT AVG(EstimatedIncome) FROM banking_clients);

-- Result:
-- above_avg_income_clients
-- 1209

SELECT ClientID, Name, EstimatedIncome
FROM banking_clients
WHERE EstimatedIncome > (SELECT AVG(EstimatedIncome) FROM banking_clients)
ORDER BY EstimatedIncome DESC
LIMIT 10;

-- Result:
-- ClientID  | Name              | EstimatedIncome
-- IND86610  | Tammy Pierce      | 522330.26
-- IND70814  | Theresa Cooper    | 521159.98
-- IND48208  | Jerry Mitchell    | 520328.35
-- IND17839  | Larry Gibson      | 520192.44
-- IND47563  | Alice Marshall    | 514809.57
-- IND85022  | Carolyn Wagner    | 514507.79
-- IND91720  | Harry Gibson      | 513292.88
-- IND96715  | Gary King         | 512987.80
-- IND62941  | Joshua Gibson     | 511043.93
-- IND96098  | Eric Sullivan     | 510066.30


-- =====================================================
-- QUESTION 22
-- =====================================================

-- Question:
-- Which clients have bank deposits greater than the average bank deposits
-- across all clients? (top 10 by deposit amount)

SELECT ClientID, Name, BankDeposits
FROM banking_clients
WHERE BankDeposits > (SELECT AVG(BankDeposits) FROM banking_clients)
ORDER BY BankDeposits DESC
LIMIT 10;

-- Result:
-- ClientID  | Name              | BankDeposits
-- IND68515  | Ronald Reed       | 3890598.08
-- IND81510  | Harry Burns       | 3863355.50
-- IND70565  | Craig Hansen      | 3808500.26
-- IND91720  | Harry Gibson      | 3784994.65
-- IND47511  | Johnny Patterson  | 3760505.45
-- IND53236  | John Frazier      | 3667387.28
-- IND52376  | Scott Hart        | 3515972.56
-- IND32547  | Wayne Hart        | 3498983.55
-- IND86149  | Martin Marshall   | 3466323.35
-- IND22373  | Clarence Hart     | 3386869.41


-- =====================================================
-- QUESTION 23
-- =====================================================

-- Question:
-- What are the top 10 clients based on bank deposits, along with their
-- nationality?

SELECT ClientID, Name, Nationality, BankDeposits
FROM banking_clients
ORDER BY BankDeposits DESC
LIMIT 10;

-- Result:
-- ClientID  | Name              | Nationality | BankDeposits
-- IND68515  | Ronald Reed       | Asian       | 3890598.08
-- IND81510  | Harry Burns       | European    | 3863355.50
-- IND70565  | Craig Hansen      | European    | 3808500.26
-- IND91720  | Harry Gibson      | European    | 3784994.65
-- IND47511  | Johnny Patterson  | American    | 3760505.45
-- IND53236  | John Frazier      | European    | 3667387.28
-- IND52376  | Scott Hart        | European    | 3515972.56
-- IND32547  | Wayne Hart        | Asian       | 3498983.55
-- IND86149  | Martin Marshall   | American    | 3466323.35
-- IND22373  | Clarence Hart     | African     | 3386869.41


-- =====================================================
-- QUESTION 24
-- =====================================================

-- Question:
-- Which nationality holds the highest total bank loan amount?

SELECT Nationality, ROUND(SUM(BankLoans), 2) AS total_loans
FROM banking_clients
GROUP BY Nationality
ORDER BY total_loans DESC;

-- Result:
-- Nationality | total_loans
-- European    | 777615715.52
-- Asian       | 436187379.57
-- American    | 306027878.43
-- Australian  | 154158054.46
-- African     | 100169438.48


-- =====================================================
-- QUESTION 25
-- =====================================================

-- Question:
-- Which clients have a credit card balance greater than the average credit
-- card balance, and which banking relationship do they belong to? (top 10)

SELECT br.BankingRelationship, bc.ClientID, bc.Name, bc.CreditCardBalance
FROM banking_clients bc
JOIN banking_relationships br ON bc.BRId = br.BRId
WHERE bc.CreditCardBalance > (SELECT AVG(CreditCardBalance) FROM banking_clients)
ORDER BY bc.CreditCardBalance DESC
LIMIT 10;

-- Result:
-- BankingRelationship | ClientID  | Name               | CreditCardBalance
-- Institutional       | IND23636  | Brandon Patterson  | 13991.99
-- Retail               | IND99978  | Russell Wagner     | 13749.83
-- Private Bank         | IND99855  | Christopher Cooper | 12970.00
-- Private Bank         | IND89040  | Earl Hart          | 12841.82
-- Private Bank         | IND71997  | Robert Gibson      | 12607.68
-- Commercial           | IND22373  | Clarence Hart      | 12549.82
-- Commercial           | IND41835  | Joseph Burns       | 12379.01
-- Institutional        | IND35208  | Earl Wagner        | 12294.43
-- Private Bank         | IND76102  | Jose King          | 12102.46
-- Institutional        | IND72949  | Robert Harrison    | 11910.99


-- =====================================================
-- QUESTION 26
-- =====================================================

-- Question:
-- Who are the top 3 clients by bank deposits within each banking
-- relationship?

SELECT br.BankingRelationship, bc.ClientID, bc.Name, bc.BankDeposits
FROM banking_clients bc
JOIN banking_relationships br ON bc.BRId = br.BRId
WHERE (
  SELECT COUNT(*)
  FROM banking_clients bc2
  WHERE bc2.BRId = bc.BRId AND bc2.BankDeposits > bc.BankDeposits
) < 3
ORDER BY br.BankingRelationship, bc.BankDeposits DESC;

-- Result:
-- BankingRelationship | ClientID  | Name              | BankDeposits
-- Commercial           | IND91720  | Harry Gibson      | 3784994.65
-- Commercial           | IND22373  | Clarence Hart     | 3386869.41
-- Commercial           | IND19935  | William Perry     | 3368735.54
-- Institutional        | IND68515  | Ronald Reed       | 3890598.08
-- Institutional        | IND86149  | Martin Marshall   | 3466323.35
-- Institutional        | IND57702  | Fred Cole         | 3359892.50
-- Private Bank         | IND81510  | Harry Burns       | 3863355.50
-- Private Bank         | IND70565  | Craig Hansen      | 3808500.26
-- Private Bank         | IND47511  | Johnny Patterson  | 3760505.45
-- Retail                | IND52376  | Scott Hart        | 3515972.56
-- Retail                | IND27653  | Terry Harrison    | 3210118.00
-- Retail                | IND76909  | Frank Fox         | 3049414.76


-- =====================================================
-- QUESTION 27
-- =====================================================

-- Question:
-- Show a combined view of each client's banking relationship, gender, and
-- investment advisor (first 10 rows), joining all four tables.

SELECT br.BankingRelationship, g.Gender, ia.InvestmentAdvisor, bc.ClientID, bc.Name
FROM banking_clients bc
JOIN banking_relationships br ON bc.BRId = br.BRId
JOIN gender g ON bc.GenderId = g.GenderId
JOIN investment_advisors ia ON bc.IAId = ia.IAId
LIMIT 10;

-- Result:
-- BankingRelationship | Gender | InvestmentAdvisor  | ClientID  | Name
-- Retail                | Male   | Victor Dean        | IND81288  | Raymond Mills
-- Institutional         | Male   | Jeremy Porter      | IND65833  | Julia Spencer
-- Private Bank          | Female | Ernest Knight      | IND47499  | Stephen Murray
-- Commercial            | Male   | Eric Shaw          | IND72498  | Virginia Garza
-- Retail                | Female | Kevin Kim          | IND60181  | Melissa Sanders
-- Retail                | Male   | Victor Rogers      | IND78532  | Samuel Hudson
-- Retail                | Female | Eugene Cunningham  | IND95683  | Timothy Alexander
-- Institutional         | Female | Joe Carroll        | IND40785  | Carl Martin
-- Institutional         | Female | Steve Sanchez      | IND13570  | Philip Day
-- Private Bank          | Male   | Lawrence Sanchez   | IND53299  | Jason Sims
-- (result truncated -- more rows exist)


-- =====================================================
-- QUESTION 28
-- =====================================================

-- Question:
-- Which loyalty classification has the highest average estimated income?

SELECT LoyaltyClassification, ROUND(AVG(EstimatedIncome), 2) AS avg_income
FROM banking_clients
GROUP BY LoyaltyClassification
ORDER BY avg_income DESC;

-- Result:
-- LoyaltyClassification | avg_income
-- Silver                | 175105.56
-- Jade                  | 172418.94
-- Gold                  | 167876.15
-- Platinum              | 163760.18


-- =====================================================
-- QUESTION 29
-- =====================================================

-- Question:
-- How many clients hold more in bank deposits than they owe in bank loans?

SELECT COUNT(*) AS deposits_greater_than_loans
FROM banking_clients
WHERE BankDeposits > BankLoans;

-- Result:
-- deposits_greater_than_loans
-- 1494


-- =====================================================
-- QUESTION 30
-- =====================================================

-- Question:
-- Which 5 investment advisors have the highest average bank deposits among
-- the clients they manage?

SELECT ia.InvestmentAdvisor, ROUND(AVG(bc.BankDeposits), 2) AS avg_deposits, COUNT(*) AS num_clients
FROM banking_clients bc
JOIN investment_advisors ia ON bc.IAId = ia.IAId
GROUP BY ia.InvestmentAdvisor
ORDER BY avg_deposits DESC
LIMIT 5;

-- Result:
-- InvestmentAdvisor | avg_deposits | num_clients
-- Sean Vasquez      | 907293.33    | 88
-- Peter Castillo    | 753719.72    | 176
-- Jeremy Porter     | 732934.23    | 177
-- Joe Carroll       | 719062.86    | 177
-- Jack Phillips     | 713730.25    | 88

-- =====================================================
-- END OF FILE
-- =====================================================
