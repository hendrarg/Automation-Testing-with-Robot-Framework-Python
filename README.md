# Lion Parcel & SauceDemo Robot Framework Automation

Repository ini berisi automation testing untuk aplikasi **Lion Parcel (Android)** dan **SauceDemo (Web)** menggunakan [Robot Framework](https://robotframework.org/), [SeleniumLibrary](https://robotframework.org/SeleniumLibrary/SeleniumLibrary.html), dan [AppiumLibrary](https://robotframework.org/AppiumLibrary/AppiumLibrary.html).

---

## Struktur Folder

```
robot/
│
├── APIreqres/
│   ├── APItest.robot
│   ├── keywords.robot
│   └── variables.robot
│
├── saucedemo/
│   ├── test.robot
│   ├── keywords.robot
│   └── variables.robot
│
└── applionparcel/
│   ├── test.robot
│   ├── keywords.robot
│   └── (test file sesuai kebutuhan)
│
└── sortevenodd/
    └── sort_even_odd.py
```

---

## Penjelasan File

### **APIreqres/**
- **APItest.robot**  
  Berisi test case API (GET/POST) ke [reqres.in](https://reqres.in) menggunakan RequestsLibrary.
- **keywords.robot**  
  Kumpulan custom keyword untuk API testing (create session, parse response, dsb).
- **variables.robot**  
  Variabel global untuk endpoint, payload, dsb.

### **saucedemo/**
- **test.robot**  
  Test case web automation untuk login dan checkout di [saucedemo.com](https://www.saucedemo.com).
- **keywords.robot**  
  Kumpulan keyword web (open browser, input username, verifikasi, dsb).
- **variables.robot**  
  Variabel global (URL, browser, dsb).

### **applionparcel/**
- **keywords.robot**  
  Kumpulan keyword untuk automation Android App Lion Parcel (start app, input address, cek tarif, dsb).
  - Menggunakan AppiumLibrary.
  - Contoh keyword: `Start Android App`, `Input Address`, `Submit Cek Tarif`, `Verify Total Tariff`, dll.
- **(test file)**  
  Silakan buat file test case sesuai kebutuhan, import `keywords.robot` untuk menjalankan automation.

  ### sortevenodd
- **sort_even_odd.py**  
  Create a reusable function, The function return an array of integers sorted in descending order, even numbers first then odd numbers from the input array.
  input : [3,2,5,1,8,9,6]
  output : [8,6,2,9,5,3,1]

---

## Cara Menjalankan

### **1. Install Dependencies**
```bash
pip install robotframework robotframework-seleniumlibrary robotframework-appiumlibrary robotframework-requests
```

### **2. Web Automation (SauceDemo)**
```bash
cd robot/saucedemo
robot test.robot
```

### **3. API Automation (Reqres)**
```bash
cd robot/APIreqres
robot APItest.robot
```

### **4. Android Automation (Lion Parcel)**
- Pastikan Appium server sudah berjalan dan device/emulator sudah siap.
- Edit variabel di `applionparcel/keywords.robot` sesuai device/app Anda.
- Jalankan test case (misal `lionparcel_test.robot`):
```bash
cd robot/applionparcel
robot lionparcel_test.robot
```

### **5. Function sortevenodd**
```bash
python sortevenodd/sort_even_odd.py
---

## Catatan

- Untuk Android, pastikan Appium server dan device sudah siap sebelum menjalankan test.
- Untuk web, pastikan driver browser (Chrome/Firefox) sudah terinstall.

---

## Tujuan

- Pre test Recruitment Quality Assurance Engineer

