-- Thiết kế I/O & luồng xử lý (Backend)
-- Input:
-- min_trust_score
-- Output:
-- Nhận min_trust_score từ hệ thống
-- Kiểm tra:
-- Nếu min_trust_score <0
-- gán lại min_trust_score = 0 
-- Nếu min_trust_score > 100
-- gán lại min_trust_score = 100 


SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
AND trust_score >= :min_trust_score
ORDER BY distance_km ASC, trust_score ASC;