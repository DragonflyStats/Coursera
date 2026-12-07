
### Question  1

What do we call a normalized version of the star schema?

A. Snowflake schema

B. Normalized schema

C. Product schema

D. Parent dimension

Correct, the normalized version of the star schema is called a snowflake schema, due to its multiple layers of branching which resembles a snowflake pattern.

The correct answer is A. Snowflake schema. A snowflake schema is a more normalized version of the star schema, where dimension tables are normalized into multiple related tables to reduce redundancy and improve data integrity.

------------------------------------------------

### Question  2

Considering a general architectural model for an Enterprise Data Warehouse, which of these components is holding data and developing workflows? 

A.  ***Correct***Staging and sandbox areas

B. Data sources

C. ***Incorrect*** Data marts

D. ***Incorrect*** Enterprise data warehouse repository

The correct answer is D. 

Enterprise data warehouse repository. This component is central to the data warehouse architecture, holding the aggregated, cleansed, and processed data that supports developing workflows for various analytical and reporting purposes.


------------------------------------------------

### Question  3

Materialized Views can be set up to have different refresh options, such as: (Select 1 answer).

A. Manually refresh

B. Automatically

C. Never, upon request, and immediately

D. Populated

The correct answer is C. Never, upon request, and immediately. Materialized Views in databases can have different refresh options such as never refreshing, refreshing upon request, or refreshing immediately to ensure the data is up-to-date.

Materialized Views can be set up to have different refresh options, such as “never” (they are only populated when created, which is useful if the data seldom changes), “upon request” (manually refresh, for example, after changes to the data have been made, or scheduled refresh, for example, after daily data loads), and “immediately” (automatically refresh after every statement).

------------------------------------------------

### Question  4

Accumulating snapshot fact tables are used to __________. 

A. extract data

B. record events

C. load data

D. process events

Accumulating snapshot fact tables are used to record events. They capture the cumulative history of events as they progress through their lifecycle, making them ideal for tracking the status and milestones of processes over time.

------------------------------------------------

### Question  5

In what location is data from source systems extracted to?


A. Operating system

B. Business intelligence platform

C. Staging area

D. Target systems

The correct answer is C. Staging area. Data from source systems is typically extracted to a staging area, where it can be cleaned, transformed, and prepared before being loaded into the target system or data warehouse.

------------------------------------------------

### Question  6

Materialized views can be used to __________.

A. ***Correct*** replicate data

B. ***Incorrect*** safely work with affecting source database

C. ***Incorrect*** automatically save query results 

D. ***Incorrect*** synchronize updates


------------------------------------------------
