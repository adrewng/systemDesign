# Kubernetes Workloads Examples

Repo này chứa các ví dụ manifest Kubernetes nằm trong thư mục `k8s/workloads`.
Tất cả workload trong phần này đều dùng image: `kanibot/k8s-pod:latest` (container lắng nghe port `3000`).

Ngoài ra còn có các ví dụ “resource” phổ biến ở `k8s/resources` (Service, ConfigMap, PV/PVC...).

## Cách dùng nhanh

Áp dụng 1 file:

```sh
kubectl apply -f k8s/workloads/pod.yaml
```

Xóa 1 file:

```sh
kubectl delete -f k8s/workloads/pod.yaml
```

Lưu ý: để thao tác dễ hơn, mỗi manifest đều có `labels: app=...` để bạn có thể lọc bằng `kubectl get ... -l app=...`.

## Các loại workload trong `k8s/workloads`

### Pod (`k8s/workloads/pod.yaml`)

`Pod` là đơn vị nhỏ nhất trong Kubernetes, đại diện cho một (hoặc nhiều) container chạy cùng network namespace.

Điểm chính:

- `kubectl` áp trực tiếp `Pod` sẽ tạo ra Pod chạy 1 lần.
- Không có cơ chế tự “tự phục hồi” theo mong muốn (nếu Pod chết thì Kubernetes không tự tạo lại, vì không có controller quản lý).

### Deployment (`k8s/workloads/deployment.yaml`)

`Deployment` quản lý việc chạy một tập các Pod theo số lượng mong muốn (thông qua `ReplicaSet` bên dưới).

Điểm chính:

- Duy trì số replica mong muốn (self-healing).
- Hỗ trợ rolling update khi bạn thay đổi image/config.
- Phù hợp cho ứng dụng “stateless” (không cần định danh/stored state ổn định).

### ReplicaSet (`k8s/workloads/replicaset.yaml`)

`ReplicaSet` đảm bảo luôn có đúng `N` Pod khớp với `selector`.

Điểm chính:

- Tự tạo thêm Pod nếu thiếu và không chạy quá nhiều nếu đã đủ.
- Thường ít khi bạn dùng trực tiếp trong dự án thực tế; hầu hết là `Deployment` sẽ tạo/điều khiển ReplicaSet.

### DaemonSet (`k8s/workloads/daemonset.yaml`)

`DaemonSet` đảm bảo mỗi Node (hoặc mỗi Node match điều kiện) sẽ chạy đúng 1 Pod.

Điểm chính:

- Dùng cho các “agent” kiểu: log collector, metrics exporter, network plugin, security agent...
- Khi cluster scale thêm Node mới, DaemonSet sẽ tự tạo Pod trên Node mới.

### StatefulSet (`k8s/workloads/statefulset.yaml`)

`StatefulSet` quản lý ứng dụng có “state”/tính ổn định, ví dụ: database, message broker, service cần định danh bền vững.

Điểm chính:

- Mỗi Pod nhận một tên/ID ổn định (ví dụ: `app-0`, `app-1`, ...).
- Có thể gắn storage bền bằng `volumeClaimTemplates` (mặc định mỗi replica sẽ có PVC riêng).
- Khi scale hoặc update, thứ tự có thể được kiểm soát tốt hơn so với Deployment.

Trong file này, mình có kèm luôn headless `Service` để StatefulSet có network identity ổn định:

- `Service` clusterIP: `None`
- `serviceName` của StatefulSet trỏ tới service đó.

### Job (`k8s/workloads/job.yaml`)

`Job` dùng khi bạn muốn chạy tác vụ tới khi “hoàn thành” (completions), không chạy mãi như Deployment.

Điểm chính:

- Pod chạy theo `restartPolicy` (ở đây để `Never`).
- Nếu thất bại, Job có thể retry theo `backoffLimit`.
- Phù hợp cho: batch processing, xử lý dữ liệu theo lô, chạy migration, import/export...

### CronJob (`k8s/workloads/cronjob.yaml`)

`CronJob` là scheduler cho `Job`.

Điểm chính:

- Lên lịch chạy Job theo `schedule` (cron format).
- Mỗi lần chạy sẽ tạo ra một `Job` mới.
- Phù hợp cho: chạy tác vụ định kỳ như backup, dọn rác, report, sync dữ liệu...

## Resources trong `k8s/resources`

Xem thêm: `k8s/resources/README.md`.
ây để `Never`).

- Nếu thất bại, Job có thể retry theo `backoffLimit`.
- Phù hợp cho: batch processing, xử lý dữ liệu theo lô, chạy migration, import/export...

### CronJob (`k8s/workloads/cronjob.yaml`)

`CronJob` là scheduler cho `Job`.

Điểm chính:

- Lên lịch chạy Job theo `schedule` (cron format).
- Mỗi lần chạy sẽ tạo ra một `Job` mới.
- Phù hợp cho: chạy tác vụ định kỳ như backup, dọn rác, report, sync dữ liệu...

## Resources trong `k8s/resources`

Xem thêm: `k8s/resources/README.md`.
