Here is a clear, step-by-step walkthrough to complete **Part 1: Clean and Prepare the Data** in Excel for the web so your file passes the automated grading criteria cleanly.

### Step 1: Upload and Convert to `.XLSX`

1. Download `Montgomery_Fleet_Equipment_Inventory_FA_PART_1_START.CSV` from your course platform.
2. Go to Excel for the web (via OneDrive or Microsoft 365) and upload the `.CSV` file, then click to open it.
3. If the file opens in read-only mode, click **Viewing** in the top-right toolbar and switch it to **Editing**.
4. When prompted to convert the file format, click **Convert** (or go to **File > Save As > Save as** to create an `.XLSX` copy).

---

### Step 2: Adjust Column Widths

1. Select the entire worksheet by clicking the **Select All** triangle at the top-left corner (above Row 1 and to the left of Column A), or press `Ctrl + A`.
2. Double-click the boundary line between any two column headers (for example, between **A** and **B**) to auto-fit all column widths so no text or numbers are truncated (`###`).

---

### Step 3: Remove Empty Rows

1. Click any cell inside your dataset, go to the **Data** tab on the ribbon, and click **Filter** (or press `Ctrl + Shift + L`).
2. Click the filter drop-down arrow on the first column header (e.g., `Department` or `Equipment ID`), uncheck **Select All**, scroll to the bottom, and check **(Blanks)**.
3. Select all visible blank rows by dragging across their row numbers on the left, right-click the selected row numbers, and choose **Delete Rows**.
4. Go back to the filter drop-down and click **Clear Filter** (or click **Filter** on the **Data** tab to turn filters off) so all remaining records reappear.

---

### Step 4: Remove Duplicate Records

1. Click any cell inside your dataset.
2. Go to the **Data** tab and select **Remove Duplicates**.
3. Ensure **My data has headers** is checked and **all columns** are selected, then click **OK**.
4. Excel will display a prompt confirming how many duplicate rows were removed and how many unique rows remain—click **OK**.

---

### Step 5: Fix Spelling Mistakes

1. Go to the **Review** tab on the ribbon and click **Spelling** (or press `F7`).
2. Review any flagged words in the data (such as misspelled equipment types, descriptions, or department terms). Select the proper spelling and click **Change** (or **Change All** if the same typo appears multiple times).
3. *Tip:* You can also click the filter drop-down on categorical columns (like `Equipment Type` or `Status`) to quickly spot misspelled category names in the unique values list and fix them using **Find and Replace** (`Ctrl + H`).

---

### Step 6: Remove Double-Spaces (Whitespace)

1. Press `Ctrl + H` (or go to **Home > Find & Select > Replace**) to open the **Find and Replace** dialog.
2. In the **Find what** box, press the spacebar **twice** (`  `).
3. In the **Replace with** box, press the spacebar **once** (` `).
4. Click **Replace All**.
5. Repeat clicking **Replace All** until Excel reports `0 replacements` (this ensures triple- or quadruple-spaces are also reduced down to single spaces).

---

### Step 7: Combine Split Department Names Using Flash Fill

When the CSV imported, the department names were split across two adjacent columns (e.g., Column A and Column B).

1. Insert a new blank column immediately to the right of the two split department columns (right-click the column header to the right and select **Insert Columns**).
2. Give the new column the header **`Department`**.
3. In the first data row of this new column, manually type the exact full department name matching the official list below:
* Board of Elections
* Circuit Court
* Community Engagement Cluster
* Community Use of Public Facilities
* Consumer Protection
* Correction and Rehabilitation
* County Executives Office
* Economic Development
* Environmental Protection
* Finance
* Fire and Rescue
* General Services
* Health and Human Services


4. Press `Enter`, then type the second row's full department name (or select the first filled cell, go to the **Data** tab, and click **Flash Fill** / press `Ctrl + E`).
5. Verify that every row in the new `Department` column populated accurately and matches the exact spelling in the list above (note: `County Executives Office` has no apostrophe).
6. Select the two old split department columns, right-click their headers, and select **Delete Columns**. Re-adjust column widths if needed.

---

### Step 8: Download Your Completed Workbook

1. Go to **File > Save As > Download a Copy**.
2. Save the file locally with the exact required filename:
`Montgomery_Fleet_Equipment_Inventory_FA_PART_1_END.XLSX`
3. Upload this file to the course submission portal for Part 1 grading.

Would you like a quick checklist to verify your row counts and formatting before uploading, or are you ready to move on to Part 2 (Pivot Tables)?
