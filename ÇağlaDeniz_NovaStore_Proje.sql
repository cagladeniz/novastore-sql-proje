-- ================================================================
-- DDL
-- ================================================================

-- Veri tabanı
CREATE DATABASE NovaStoreDB;
GO

USE NovaStoreDB;
GO

-- Categories
CREATE TABLE Categories (
    CategoryID   INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);
GO

-- Customers
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName   VARCHAR(50) NOT NULL,
    City       VARCHAR(20),
    Email      VARCHAR(100) UNIQUE
);
GO

-- Products
CREATE TABLE Products (
    ProductID   INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price       DECIMAL(10,2),
    Stock       INT DEFAULT 0,
    CategoryID  INT FOREIGN KEY REFERENCES Categories(CategoryID)
);
GO

-- Orders
CREATE TABLE Orders (
    OrderID     INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID  INT FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderDate   DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2)
);
GO

-- OrderDetails
CREATE TABLE OrderDetails (
    DetailID  INT IDENTITY(1,1) PRIMARY KEY,
    OrderID   INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity  INT
);
GO


-- ================================================================
-- Veri Girişi
-- ================================================================

-- Kategoriler
INSERT INTO Categories (CategoryName) VALUES
('Elektronik'),
('Giyim'),
('Kitap'),
('Kozmetik'),
('Ev ve Yaşam');
GO

-- Ürünler
INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES
('Kablosuz Kulaklık', 899.90, 15, 1),
('Akıllı Saat', 1299.00, 8, 1),
('Bluetooth Hoparlör', 450.50, 25, 1),
('Erkek Ceket', 650.00, 12, 2),
('Kadın Elbise', 380.00, 30, 2),
('Spor Ayakkabı', 799.90, 18, 2),
('Roman Seti', 220.00, 40, 3),
('Kişisel Gelişim Kitabı', 95.00, 60, 3),
('Parfüm', 540.00, 10, 4),
('Nemlendirici Krem', 175.50, 22, 4),
('Mutfak Robotu', 1450.00, 6, 5),
('Yatak Örtüsü Seti', 320.00, 14, 5);
GO

-- Müşteriler
INSERT INTO Customers (FullName, City, Email) VALUES
('Ahmet Yılmaz', 'İstanbul', 'ahmet.yilmaz@mail.com'),
('Elif Kaya', 'Ankara', 'elif.kaya@mail.com'),
('Mehmet Demir', 'İzmir', 'mehmet.demir@mail.com'),
('Zeynep Şahin', 'Bursa', 'zeynep.sahin@mail.com'),
('Can Öztürk', 'İstanbul', 'can.ozturk@mail.com'),
('Ayşe Yıldız', 'Antalya', 'ayse.yildiz@mail.com');
GO

-- Siparişler
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2026-05-02', 1339.90),  -- OrderID 1  - Ahmet Yılmaz
(2, '2026-05-10', 1190.00),  -- OrderID 2  - Elif Kaya
(3, '2026-05-18', 1599.80),  -- OrderID 3  - Mehmet Demir
(1, '2026-06-01', 1584.00),  -- OrderID 4  - Ahmet Yılmaz
(4, '2026-06-05', 671.00),   -- OrderID 5  - Zeynep Şahin
(5, '2026-06-15', 1450.00),  -- OrderID 6  - Can Öztürk
(6, '2026-06-20', 1210.50),  -- OrderID 7  - Ayşe Yıldız
(2, '2026-07-01', 315.00),   -- OrderID 8  - Elif Kaya
(1, '2026-07-10', 715.50),   -- OrderID 9  - Ahmet Yılmaz
(3, '2026-07-15', 1549.90);  -- OrderID 10 - Mehmet Demir
GO

INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1),   -- Kablosuz Kulaklık
(1, 7, 2),   -- Roman Seti
(2, 4, 1),   -- Erkek Ceket
(2, 9, 1),   -- Parfüm
(3, 6, 2),   -- Spor Ayakkabı
(4, 2, 1),   -- Akıllı Saat
(4, 8, 3),   -- Kişisel Gelişim Kitabı
(5, 10, 2),  -- Nemlendirici Krem
(5, 12, 1),  -- Yatak Örtüsü Seti
(6, 11, 1),  -- Mutfak Robotu
(7, 5, 2),   -- Kadın Elbise
(7, 3, 1),   -- Bluetooth Hoparlör
(8, 7, 1),   -- Roman Seti
(8, 8, 1),   -- Kişisel Gelişim Kitabı
(9, 9, 1),   -- Parfüm
(9, 10, 1),  -- Nemlendirici Krem
(10, 1, 1),  -- Kablosuz Kulaklık
(10, 4, 1);  -- Erkek Ceket
GO


-- ================================================================
-- DQL
-- ================================================================

-- 1. Temel Listeleme: Soru: Stok miktarı 20'den az olan ürünlerin adını ve stok miktarını, stok miktarına göre "AZALAN" sırada listeleyin.
SELECT ProductName, Stock
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;
GO

-- 2. Veri Birleştirme (JOIN): Soru: Hangi müşteri, hangi tarihte sipariş vermiş? Sonuçta Müşteri Adı, Şehir, Sipariş Tarihi ve Toplam Tutar gözüksün.
SELECT c.FullName, c.City, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
ORDER BY o.OrderDate;
GO

-- 3. Çoklu Birleştirme ve Detay Raporu: Soru: "Ahmet Yılmaz" (veya verinizdeki bir müşteri) isimli müşterinin aldığı ürünlerin isimlerini, fiyatlarını ve kategorilerini listeleyin.
SELECT c.FullName, p.ProductName, p.Price, cat.CategoryName
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Categories cat ON p.CategoryID = cat.CategoryID
WHERE c.FullName = 'Ahmet Yılmaz';
GO

-- 4. Gruplama ve Aggregate Fonksiyonlar: Soru: Hangi kategoride toplam kaç adet ürünümüz var? (Örn: Elektronik - 5 ürün).
SELECT cat.CategoryName, COUNT(p.ProductID) AS UrunSayisi
FROM Categories cat
LEFT JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryName
ORDER BY UrunSayisi DESC;
GO

-- 5. Ciro Analizi (Zor): Soru: Her müşterinin şirkete kazandırdığı toplam ciro nedir? En çok harcama yapan müşteriden en aza doğru sıralayın.
SELECT c.FullName, SUM(o.TotalAmount) AS ToplamCiro
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.FullName
ORDER BY ToplamCiro DESC;
GO

-- 6. Zaman Analizi: Soru: Bugünün tarihine göre, siparişlerin üzerinden kaç gün geçtiğini hesaplayan bir sorgu yazın.
SELECT OrderID, OrderDate, DATEDIFF(DAY, OrderDate, GETDATE()) AS GecenGunSayisi
FROM Orders
ORDER BY OrderDate;
GO


-- ================================================================
-- İleri seviye veri tabanı nesneleri
-- ================================================================

-- 1. View (Görünüm) Oluşturma: Sürekli uzun JOIN sorguları yazmamak için; Müşteri Adı, Sipariş Tarihi, Ürün Adı ve Adet bilgilerini tek bir tablodaymış gibi getiren vw_SiparisOzet isminde bir VIEW oluşturun.
CREATE VIEW vw_SiparisOzet AS
SELECT c.FullName, o.OrderDate, p.ProductName, od.Quantity
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID;
GO

SELECT * FROM vw_SiparisOzet;

-- 2. Yedekleme (Backup): Projenizi tamamladıktan sonra NovaStoreDB veri tabanının C:\Yedek\ klasörüne yedeğini alan T-SQL komutunu yazın.
BACKUP DATABASE NovaStoreDB
TO DISK = 'C:\Yedek\NovaStoreDB.bak'
WITH FORMAT, INIT, NAME = 'NovaStoreDB-Tam Yedek';
GO
