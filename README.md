# 🌍 Global Earthquake Analytics (2001–2022)

This project presents a complete end-to-end **Earthquake Analytics Dashboard** based on global seismic data from 2001–2022.  
It includes **data cleaning, exploratory analysis (EDA), statistical modeling, clustering**, and a fully interactive **Power BI dashboard**.

---

## 📌 Project Highlights

### ✔ Data Processing & EDA (R)
- Cleaned 775 earthquake records  
- Created new engineered features:  
  - **Magnitude Category (Weak / Moderate / Strong / Major / Great)**  
  - **Depth Category (Shallow / Intermediate / Deep)**  
  - Year, Month, Weekday extracted  
- Performed hypothesis testing  
- Correlation analysis between *magnitude, depth, MMI, CDI, SIG*  
- K-means clustering for pattern discovery  

---

## 📊 Power BI Dashboard

### **Page 1 — Global Earthquake Overview**
- Total Earthquakes  
- Average Magnitude  
- Average Depth  
- Maximum Magnitude  
- Bar chart: Earthquakes by depth category  
- Donut chart: Magnitude distribution  
- Top 10 affected countries  
- Trend line: earthquakes per year  
- Filters: `Year`, `Magnitude Category`, `Country`

### **Page 2 — Deep Insights Dashboard**
- Scatterplot: Depth vs Magnitude (colored by magnitude category)  
- (Optional) Map visualization  
- Slicers inherited from Page 1  

---

## 🛠 Tools Used
- **R** (EDA, modeling)  
- **Power BI** (Dashboard creation)  
- **GitHub** (version control)

---

## 📁 Repository Structure
# global-earthquake-analytics-2001-2022
