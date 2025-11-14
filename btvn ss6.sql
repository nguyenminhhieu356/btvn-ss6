-- Bài 5
CREATE TABLE Sach (
    MaSach INT PRIMARY KEY AUTO_INCREMENT,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);

INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia)
VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

-- Bài 6
SELECT *FROM Sach
WHERE NamXuatBan >= 1990
  AND NamXuatBan <= 2000;
  
  SELECT *FROM Sach
WHERE TenSach = 'Harry Potter và Hòn đá Phù thủy'
   OR TenSach = 'Harry Potter và Phòng chứa Bí mật';
   
   SELECT *FROM Sach
WHERE MaTacGia = 1
  AND NamXuatBan > 2000;

-- Bài 7
SELECT *FROM Sach
ORDER BY NamXuatBan DESC;

SELECT *FROM DocGia
ORDER BY TenDocGia ASC;

CREATE TABLE PhieuMuon (
    MaPhieuMuon INT PRIMARY KEY AUTO_INCREMENT,
    NgayMuon DATE,
    NgayTra DATE NULL,
    MaDocGia INT,
    MaSach INT,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);

-- Bài 8
ALTER TABLE Sach
ADD TrangThai VARCHAR(50);

UPDATE Sach
SET TrangThai = 'Còn hàng'
WHERE NamXuatBan < 2000;

UPDATE Sach
SET TrangThai = 'Mới nhập'
WHERE NamXuatBan >= 2000;

-- Bài 9
INSERT INTO PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra)
VALUES
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');

SELECT *FROM PhieuMuon
WHERE MaDocGia = 1;

SELECT *FROM PhieuMuon
WHERE NgayTra IS NULL;

-- Bài 10
SELECT *FROM PhieuMuon
WHERE MaDocGia = 1
  AND NgayTra IS NULL;
  
  DELETE FROM PhieuMuon
WHERE MaDocGia = 1;

DELETE FROM DocGia
WHERE MaDocGia = 1;









