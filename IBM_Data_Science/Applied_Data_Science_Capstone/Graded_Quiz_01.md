## Graded Quiz: Data Collection API with Webscraping

Here are the exact answers for each of the four quiz questions based on your SpaceX API Data Collection and Web Scraping lab outputs:

1. **Question 1:** **`2006`**
* In the first row (`flight_number = 1`, FalconSat), `static_fire_date_utc` is `2006-03-17T00:00:00.000Z`, so the year is **2006**.


2. **Question 2:** **`90`**
* After filtering out the 4 Falcon 1 launches (`data_falcon9 = launch_df[launch_df['BoosterVersion']!='Falcon 1']`), **90** Falcon 9 launches remain (`90 rows × 17 columns`).


3. **Question 3:** **`26`**
* Running `data_falcon9.isnull().sum()` at the end of the API data collection lab shows **26** missing values (`None`) for `LandingPad` (while all other columns have `0` missing values after imputing `PayloadMass`).


4. **Question 4:** **`<title> List of Falcon 9 and Falcon Heavy launches - Wikipedia </title>`**
* Calling `soup.title` returns the HTML `<title>` element of the parsed Wikipedia page (`<title> List of Falcon 9 and Falcon Heavy launches - Wikipedia </title>`).
