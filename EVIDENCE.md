# BÁO CÁO MINH CHỨNG HOÀN THÀNH BÀI TẬP (EVIDENCE REPORT)

- **Học viên:** Nguyễn Duy Hoàng (bearh141)
- **Email nhận thông báo:** `dhoang1401@gmail.com`
- **Email sinh viên:** `nguyenduyhoang3@dtu.edu.vn`
- **Dự án:** Phát hiện dữ liệu nhạy cảm trên Amazon S3 bằng Amazon Macie, gửi cảnh báo qua EventBridge & SNS.

---

## 1. Minh chứng Tạo S3 Bucket & Tải lên tệp kiểm thử (S3 Creation & Upload)

![S3 Bucket chứa 2 file dữ liệu thử nghiệm](images/s3_bucket.png)

---

## 2. Minh chứng Xác nhận Đăng ký Email Nhận cảnh báo (SNS Subscription Confirmation)

![Màn hình xác nhận đăng ký nhận email thành công](images/sns_subscription.png)

---

## 3. Minh chứng Macie Classification Job được khởi chạy (Macie Scan Job)

![Amazon Macie job quét dữ liệu nhạy cảm](images/macie_job.png)

---

## 4. Minh chứng Kết quả Phát hiện Dữ liệu Nhạy cảm (Macie Findings)

![Kết quả phát hiện dữ liệu nhạy cảm của Macie](images/macie_findings.png)

---

## 5. Minh chứng Email Cảnh báo Tự động (Email Alert Received)

![Email thông báo phát hiện dữ liệu nhạy cảm từ SNS](images/email_alert.png)
