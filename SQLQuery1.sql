CREATE DATABASE ApiDemo;
GO

-- Sử dụng database
USE ApiDemo;
GO

-- Tạo bảng loại sản phẩm
CREATE TABLE tblLoaiSP
(
    MaLoai INT PRIMARY KEY IDENTITY(1,1),
    TenLoai NVARCHAR(100) NOT NULL
);
GO

-- Tạo bảng sản phẩm
CREATE TABLE tblSanPham
(
    MaSP INT PRIMARY KEY IDENTITY(1,1),
    TenSP NVARCHAR(150) NOT NULL,
    SoLuong INT NOT NULL,
    MaLoai INT NOT NULL,

    CONSTRAINT FK_tblSanPham_tblLoaiSP
    FOREIGN KEY (MaLoai)
    REFERENCES tblLoaiSP(MaLoai)
);
GO
INSERT INTO tblLoaiSP(TenLoai)
VALUES
(N'Điện thoại'),
(N'Laptop'),
(N'Phụ kiện');
GO

-- Thêm dữ liệu mẫu cho bảng sản phẩm
INSERT INTO tblSanPham(TenSP, SoLuong, MaLoai)
VALUES
(N'iPhone 15', 10, 1),
(N'Dell Inspiron', 5, 2),
(N'Chuột Logitech', 20, 3);
GO

-- Tạo bảng điện thoại
CREATE TABLE tblDienThoai
(
    MaDT INT PRIMARY KEY IDENTITY(1,1),
    TenDT NVARCHAR(150) NOT NULL,
    Gia INT NOT NULL,
    Anh NVARCHAR(500) NULL,
    MoTa NVARCHAR(MAX) NULL
);
GO

-- Thêm dữ liệu cho bảng điện thoại
INSERT INTO tblDienThoai(TenDT, Gia, Anh, MoTa)
VALUES
(N'iPhone 15 pro Max', 18000000, N'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/i/p/iphone-15-pro-max_3.png', N'Phone 15 Pro Max là một chiếc điện thoại thông minh cao cấp được mong đợi nhất năm 2023. Với nhiều tính năng mới và cải tiến, iPhone 15 Pro Max chắc chắn sẽ là một lựa chọn tuyệt vời cho những người dùng đang tìm kiếm một chiếc điện thoại có hiệu năng mạnh mẽ, camera chất lượng và thiết kế sang trọng. Sản phẩm chính hãng, đảm bảo chất lượng. Thế Giới Di Động là nhà bán lẻ điện thoại di động lớn nhất Việt Nam, cam kết cung cấp sản phẩm chính hãng, đảm bảo chất lượng. Bạn có thể yên tâm về xuất xứ sản phẩm và có thể tận hưởng trải nghiệm sử dụng tốt nhất.'),
(N'iPhone 15', 14000000, N'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/i/p/iphone-15_2__1.png', N'Hàng chính hãng'),
(N'Oppo Reno 10 Pro+', 13000000, N'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/o/p/oppo-reno10-pro-plus.png', N'Hàng chính hãng'),
(N'Oppo Reno 11F', 10000000, N'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/o/p/oppo-reno11-f_1.png', N'Hàng chính hãng'),
(N'Galaxy 24 Plus', 16500000, N'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/s/a/samsung-galaxy-s24-plus.png', N'Hàng chính hãng'),
(N'Xiaomi 14', 12000000, N'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/x/i/xiaomi-14_2_.png', N'Hàng chính hãng'),
(N'Xiaomi-Redmi A3', 3000000, N'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/x/i/xiaomi-redmi-a3.png', N'Hàng chính hãng');
GO

-- Tạo bảng chuyên ngành
CREATE TABLE tblChuyenNganh
(
    MaCN  INT PRIMARY KEY IDENTITY(1,1),
    TenCN NVARCHAR(200) NOT NULL,
    MoTa  NVARCHAR(500) NULL
);
GO

-- Thêm dữ liệu mẫu cho chuyên ngành
INSERT INTO tblChuyenNganh (TenCN, MoTa)
VALUES
(N'Công nghệ phần mềm',  N'Phát triển các ứng dụng giải quyết các vấn đề thực tế'),
(N'Hệ thống thông tin',  N'Phát triển các kỹ thuật xử lý thông tin trong tổ chức'),
(N'Mạng máy tính',       N'Xử lý các vấn đề liên quan đến mạng máy tính'),
(N'An toàn thông tin',   N'Thiết kế và đảm bảo an toàn cho hệ thống máy tính');
GO

-- =============================================
-- CỬA HÀNG ĐIỆN THOẠI - DATABASE SQL SERVER
-- =============================================

CREATE DATABASE PhoneShopDB;
GO

USE PhoneShopDB;
GO

-- =============================================
-- BẢNG NGƯỜI DÙNG (Users)
-- =============================================
CREATE TABLE Users (
    UserId      INT IDENTITY(1,1) PRIMARY KEY,
    FullName    NVARCHAR(100)  NOT NULL,
    Email       NVARCHAR(150)  NOT NULL UNIQUE,
    Password    NVARCHAR(255)  NOT NULL,       -- hashed
    Phone       NVARCHAR(20),
    Address     NVARCHAR(300),
    CreatedAt   DATETIME       DEFAULT GETDATE(),
    IsActive    BIT            DEFAULT 1
);
GO

-- =============================================
-- BẢNG DANH MỤC SẢN PHẨM (Categories)
-- =============================================
CREATE TABLE Categories (
    CategoryId   INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) NOT NULL,
    Description  NVARCHAR(300)
);
GO

-- =============================================
-- BẢNG SẢN PHẨM (Products)
-- =============================================
CREATE TABLE Products (
    ProductId   INT IDENTITY(1,1) PRIMARY KEY,
    CategoryId  INT            NOT NULL REFERENCES Categories(CategoryId),
    ProductName NVARCHAR(200)  NOT NULL,
    Description NVARCHAR(MAX),
    Price       DECIMAL(18,2)  NOT NULL,
    Stock       INT            NOT NULL DEFAULT 0,
    ImageUrl    NVARCHAR(500),
    Brand       NVARCHAR(100),
    CreatedAt   DATETIME       DEFAULT GETDATE(),
    IsActive    BIT            DEFAULT 1
);
GO

-- =============================================
-- BẢNG GIỎ HÀNG (Cart)
-- =============================================
CREATE TABLE Cart (
    CartId      INT IDENTITY(1,1) PRIMARY KEY,
    UserId      INT           NOT NULL REFERENCES Users(UserId),
    ProductId   INT           NOT NULL REFERENCES Products(ProductId),
    Quantity    INT           NOT NULL DEFAULT 1,
    AddedAt     DATETIME      DEFAULT GETDATE()
);
GO

-- =============================================
-- BẢNG HÓA ĐƠN (Orders)
-- =============================================
CREATE TABLE Orders (
    OrderId     INT IDENTITY(1,1) PRIMARY KEY,
    UserId      INT            NOT NULL REFERENCES Users(UserId),
    TotalAmount DECIMAL(18,2)  NOT NULL,
    Status      NVARCHAR(50)   NOT NULL DEFAULT N'Đang xử lý',
                -- 'Đang xử lý' | 'Đã xác nhận' | 'Đang giao' | 'Hoàn thành' | 'Đã hủy'
    Note        NVARCHAR(500),
    CreatedAt   DATETIME       DEFAULT GETDATE(),
    UpdatedAt   DATETIME       DEFAULT GETDATE()
);
GO

-- =============================================
-- BẢNG CHI TIẾT HÓA ĐƠN (OrderDetails)
-- =============================================
CREATE TABLE OrderDetails (
    OrderDetailId INT IDENTITY(1,1) PRIMARY KEY,
    OrderId       INT           NOT NULL REFERENCES Orders(OrderId),
    ProductId     INT           NOT NULL REFERENCES Products(ProductId),
    Quantity      INT           NOT NULL,
    UnitPrice     DECIMAL(18,2) NOT NULL,   -- giá tại thời điểm mua
    Subtotal      AS (Quantity * UnitPrice) PERSISTED
);
GO

-- =============================================
-- DỮ LIỆU MẪU
-- =============================================

INSERT INTO Categories (CategoryName, Description)
VALUES
    (N'Samsung',  N'Điện thoại Samsung'),
    (N'Apple',    N'Điện thoại iPhone'),
    (N'Xiaomi',   N'Điện thoại Xiaomi'),
    (N'OPPO',     N'Điện thoại OPPO');
GO

INSERT INTO Products (CategoryId, ProductName, Description, Price, Stock, ImageUrl, Brand)
VALUES
    (1, N'Điện thoại 01', N'Điện thoại mới của hãng Samsung với công nghệ hiện đại', 1200.0, 50,
        'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=400', N'Samsung'),
    (1, N'Điện thoại 02', N'Samsung Galaxy A54 5G cao cấp', 800.0, 30,
        'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400', N'Samsung'),
    (2, N'Điện thoại 03', N'iPhone 15 Pro Max mới nhất', 1500.0, 20,
        'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=400', N'Apple'),
    (2, N'Điện thoại 04', N'iPhone 14 giá tốt', 602.2, 40,
        'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=400', N'Apple'),
    (3, N'Điện thoại 05', N'Xiaomi 13 Ultra camera siêu nét', 900.0, 35,
        'https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=400', N'Xiaomi'),
    (3, N'Điện thoại 06', N'Redmi Note 12 pin trâu', 300.0, 60,
        'https://images.unsplash.com/photo-1570101945621-945409a6370f?w=400', N'Xiaomi'),
    (1, N'Điện thoại 07', N'Samsung S23 Ultra flagship', 2000.0, 15,
        'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=400', N'Samsung'),
    (4, N'Điện thoại 08', N'OPPO Reno 10 thiết kế đẹp', 550.0, 25,
        'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?w=400', N'OPPO');
GO

INSERT INTO Users (FullName, Email, Password, Phone, Address)
VALUES
    (N'Vũ Văn Vinh', 'vinhvv@huit.edu.vn', 'hashed_password_here',
     '0901234567', N'140 Lê Trọng Tấn, Tân Phú, TP.HCM');
GO

-- =============================================
-- STORED PROCEDURES HỮU ÍCH
-- =============================================

-- Lấy toàn bộ sản phẩm còn hàng
CREATE PROCEDURE sp_GetActiveProducts
AS
BEGIN
    SELECT p.ProductId, p.ProductName, p.Description, p.Price,
           p.Stock, p.ImageUrl, p.Brand, c.CategoryName
    FROM   Products p
    JOIN   Categories c ON p.CategoryId = c.CategoryId
    WHERE  p.IsActive = 1 AND p.Stock > 0
    ORDER BY p.ProductId;
END;
GO

-- Tạo đơn hàng từ giỏ hàng
CREATE PROCEDURE sp_CreateOrderFromCart
    @UserId INT,
    @Note   NVARCHAR(500) = NULL
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        DECLARE @TotalAmount DECIMAL(18,2);
        SELECT @TotalAmount = SUM(c.Quantity * p.Price)
        FROM Cart c JOIN Products p ON c.ProductId = p.ProductId
        WHERE c.UserId = @UserId;

        IF @TotalAmount IS NULL
        BEGIN
            RAISERROR(N'Giỏ hàng trống', 16, 1);
            RETURN;
        END

        INSERT INTO Orders (UserId, TotalAmount, Note)
        VALUES (@UserId, @TotalAmount, @Note);

        DECLARE @OrderId INT = SCOPE_IDENTITY();

        INSERT INTO OrderDetails (OrderId, ProductId, Quantity, UnitPrice)
        SELECT @OrderId, c.ProductId, c.Quantity, p.Price
        FROM Cart c JOIN Products p ON c.ProductId = p.ProductId
        WHERE c.UserId = @UserId;

        -- Trừ tồn kho
        UPDATE p SET p.Stock = p.Stock - c.Quantity
        FROM Products p JOIN Cart c ON p.ProductId = c.ProductId
        WHERE c.UserId = @UserId;

        -- Xóa giỏ hàng
        DELETE FROM Cart WHERE UserId = @UserId;

        COMMIT;
        SELECT @OrderId AS NewOrderId;
    END TRY
    BEGIN CATCH
        ROLLBACK;
        THROW;
    END CATCH;
END;
GO

-- =============================================
-- (ApiDemo) LƯU HÓA ĐƠN MUA ĐIỆN THOẠI
-- Dùng cùng database ApiDemo + bảng tblDienThoai
-- =============================================

USE ApiDemo;
GO

IF OBJECT_ID('dbo.tblHoaDonChiTiet', 'U') IS NOT NULL DROP TABLE dbo.tblHoaDonChiTiet;
IF OBJECT_ID('dbo.tblHoaDon', 'U') IS NOT NULL DROP TABLE dbo.tblHoaDon;
GO

CREATE TABLE dbo.tblHoaDon
(
    MaHD     INT IDENTITY(1,1) PRIMARY KEY,
    UserId   INT           NOT NULL,
    TongTien DECIMAL(18,2) NOT NULL,
    NgayTao  DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

CREATE TABLE dbo.tblHoaDonChiTiet
(
    MaHDCT  INT IDENTITY(1,1) PRIMARY KEY,
    MaHD    INT NOT NULL,
    MaDT    INT NOT NULL,
    SoLuong INT NOT NULL,
    DonGia  DECIMAL(18,2) NOT NULL,
    CONSTRAINT FK_tblHoaDonChiTiet_tblHoaDon
        FOREIGN KEY (MaHD) REFERENCES dbo.tblHoaDon(MaHD) ON DELETE CASCADE,
    CONSTRAINT FK_tblHoaDonChiTiet_tblDienThoai
        FOREIGN KEY (MaDT) REFERENCES dbo.tblDienThoai(MaDT)
);
GO
