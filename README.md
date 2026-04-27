# 🎵 Music Database Application (SQL Project)

## 📌 Project Overview

The **Music Database Application** is a relational database system designed to efficiently manage and organize music library data.
It enables structured storage and retrieval of information related to **Artists, Albums, and Songs**, ensuring data consistency and optimized query performance.

---

## 🚀 Features

* Store and manage **Artist, Album, and Song** data
* Maintain relationships using **foreign keys**
* Perform efficient **data retrieval using SQL queries**
* Ensure **data integrity and reduced redundancy** through normalization
* Support for **complex queries using JOIN operations**

---

## 🛠️ Technologies Used

* **MySQL**
* SQL (DDL, DML, Joins, Constraints)

---

## 🗂️ Database Schema

### 1. Artist Table

* `artist_id` (Primary Key)
* `name`
* `genre`

### 2. Album Table

* `album_id` (Primary Key)
* `title`
* `artist_id` (Foreign Key)
* `release_year`

### 3. Song Table

* `song_id` (Primary Key)
* `title`
* `album_id` (Foreign Key)
* `duration`

---

## 🔗 Entity Relationships

* One **Artist** can have multiple **Albums**
* One **Album** can have multiple **Songs**

---

## 📊 Sample Queries

### Get all songs with album and artist details

```sql
SELECT s.title AS Song, a.title AS Album, ar.name AS Artist
FROM Song s
JOIN Album a ON s.album_id = a.album_id
JOIN Artist ar ON a.artist_id = ar.artist_id;
```

### Find songs longer than 4 minutes

```sql
SELECT * FROM Song WHERE duration > 240;
```

---

## ⚙️ How to Run the Project

1. Install MySQL
2. Open MySQL Workbench or CLI
3. Run the SQL script:

```sql
SOURCE music_database.sql;
```

4. Execute queries to view results

---

## 📈 Key Highlights

* Designed using **relational database principles**
* Applied **normalization techniques** to avoid redundancy
* Optimized schema for **efficient querying and scalability**
* Demonstrates strong understanding of **SQL and database design**

---

## 📌 Future Enhancements

* Add **User Authentication system**
* Include **Playlist management feature**
* Build a **frontend interface (React / Web App)**
* Integrate with APIs for real-time music data

---

## 👩‍💻 Author

**[Mohana Hiranmayi Surampudi]**
B.Tech CSE (Data Science)
Geethanjali College of Engineering and Technology

---
