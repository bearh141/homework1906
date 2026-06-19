# Phát hiện Dữ liệu Nhạy cảm trên Amazon S3 bằng Amazon Macie (Sử dụng Terraform)

Dự án này tự động cấu hình một giải pháp bảo mật sử dụng Terraform để:
1. Tạo một S3 bucket riêng tư và tải lên các tệp dữ liệu mẫu (một tệp sạch và một tệp chứa thông tin nhạy cảm: Số thẻ tín dụng, số An sinh xã hội SSN, email, số điện thoại).
2. Kích hoạt và cấu hình Amazon Macie để quét (classification job) S3 bucket vừa tạo.
3. Tạo Amazon SNS Topic để gửi cảnh báo qua email của bạn.
4. Thiết lập EventBridge (CloudWatch Events) Rule để bắt các kết quả phát hiện của Macie (findings) và gửi thông báo qua SNS.

## Sơ đồ Kiến trúc

```
User (Terraform) ---> S3 Bucket (Chứa file dữ liệu nhạy cảm)
                          |
                  Amazon Macie Job (Quét & Phát hiện)
                          |
                   Macie Findings
                          |
                  Amazon EventBridge
                          |
                   Amazon SNS Topic
                          |
                    Email Alert
```

## Các bước triển khai

### Bước 1: Khởi tạo và Kiểm tra cấu hình
1. Mở terminal tại thư mục chứa mã nguồn.
2. Chạy lệnh để tải các provider cần thiết:
   ```bash
   terraform init
   ```
3. Kiểm tra tính hợp lệ của mã nguồn:
   ```bash
   terraform validate
   ```

### Bước 2: Triển khai hạ tầng
Chạy lệnh apply để bắt đầu tạo tài nguyên. Hãy thay thế địa chỉ email bằng email của bạn:
```bash
terraform apply -var="email_address=your_email@example.com"
```
Nhập `yes` khi được xác nhận.

### Bước 3: Xác thực Email nhận thông báo
1. Sau khi chạy `terraform apply` thành công, hãy kiểm tra hòm thư email của bạn.
2. Bạn sẽ nhận được một email từ AWS Notification Services với tiêu đề `AWS Notification - Subscription Confirmation`.
3. Bấm vào link **Confirm Subscription** trong email đó để cho phép nhận cảnh báo.

### Bước 4: Kiểm tra Kết quả trên AWS Console
1. **S3 Bucket:** Kiểm tra xem S3 bucket mới đã được tạo và chứa 2 tệp `clean_data.txt` và `sensitive_data.txt` chưa.
2. **Amazon Macie:**
   - Truy cập trang Macie trên AWS Console.
   - Kiểm tra phần **Jobs**, bạn sẽ thấy một One-time job đang chạy hoặc đã hoàn thành.
   - Khi job hoàn thành, kiểm tra phần **Findings** để xem các cảnh báo về dữ liệu nhạy cảm phát hiện được trên tệp `sensitive_data.txt`.
3. **Email Notification:** Bạn sẽ nhận được email thông báo chi tiết về Finding từ EventBridge -> SNS gửi về hòm thư của bạn.

## Hủy tài nguyên sau khi làm xong
Để tránh phát sinh chi phí ngoài ý muốn trên AWS, hãy xóa sạch tài nguyên bằng lệnh:
```bash
terraform destroy -var="email_address=your_email@example.com"
```
Nhập `yes` để xác nhận.
