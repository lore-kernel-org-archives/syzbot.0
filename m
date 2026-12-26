Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320375;
	b=JRBVmW6tXDumj3Y3BvKuQKZFObRtbkK7jhHo8d5NASp3JJxZaU6vAadJIp9uv9XJ0J5t
	 r/wmkXJXaaS4Qq5MYu+eeJ6R8DH477huQ1fkykEKOj2AiUVUcNAUN0OWKhz18uqEYgHpu
	 oJkG8vAl47nBJS7pKKkFUVMUsUMtTLMkibw4hPRJ/j9p90vAz4ottS1yo6Tbsg2gGXo9S
	 f+o2s14KmHVwG1ptr0vfqkw0OXgXYut39DTgkiqnbn4W+3dKrNwPx7J6JcFfo/vO715m+
	 aCdIrkAIB41E4ASQJ7kYe9MiQzPbsMz+Np8P8ZlwxlAaz7ps2jNTlESBeqnn3tJ7d/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=aV8AQIgZ7LNRLu1Vhl9yVxCD7ZLl1e3Cav2zxi9velI=;
	b=ygZ3gPZYmtXeXB3QpeVL+dd50yW9C3ap3qfwMDe0RwDLq0H0gxVLTAUuj9HS6ucG91YA
	 yGNMzpYuVXRJF/TX7H77DUmICtYab6lGP6GZsrJhh8R+ZdNw0iukPjHC+T9qGs5YC8XQ8
	 pRcwK4lhjCMnCgt/ClhsmlPUKU97tBoYI/MTImbU0e0OM8+koW7mA0IsE6mzC/dnosSbC
	 R1J/9s68Y42LFEEekg47v1aFqCY1gW/f3Uz8fbuj7hJlgKl8+VlK3k7dqEN37akCfNfAQ
	 u9fGLtjqLBNGDp0MdiaoyQhr5DIIMtmudt2Yl2fnT95CBxnn4oXsKV/t6qrQX4PqUPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBr7iSVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 25AE2606A320
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 21:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBr7iSVU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 82F311F000DC;
	Sat, 26 Dec 2026 21:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798320374;
	bh=aV8AQIgZ7LNRLu1Vhl9yVxCD7ZLl1e3Cav2zxi9velI=;
	h=From:To:Cc:Subject:Date;
	b=fBr7iSVUi+lNCf1jqS9v4fQl7u5J+iD/HgY4zNhefDtNxit8+aK2Ven5PsLEPOEuP
	 r7n0nzQ5BMAALx//euVXYLuptAWECwNuW99K1z88jFkLbTiNFNNKnQNjVJTXQk13AM
	 XLfVvHZyhh9qgf9gJWXKRw+98z3BFBO8WGd+eJMPIVEtfbh2qbTR0QQwzarIZ5xOZH
	 D0M85MzBFC5wn10HCOQcp5Za0SodfS58pPL/HWL1ZgxHCR/5bPWgOaeqvLaDouOh3N
	 7MVNqMtdS7q9PtbPc4Hgsp8u++dpbKn0Q6OYV8xJD80j5gqW76f/n+gy5+K3b1f1LG
	 GVkjT4klvb6yQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] nvme-rdma: synchronize device removal with queue and PD teardown
Message-ID: <c8afab9f-4a18-4215-83ca-3c3afb3cffbf@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Sat, 26 Dec 2026 21:26:14 +0000 (UTC)

During RDMA device removal, disable_device() invokes ib_client remove
callbacks in LIFO order and expects all verbs resources on the ib_device to
be released before calling ib_cq_pool_cleanup() and ib_dealloc_device(). In
nvme-rdma, several gaps break this invariant. When built-in,
nvme_rdma_ib_client is registered before cma_client, so cma_remove_one()
runs first and blocks until all cm_ids are destroyed; however,
nvme_rdma_cm_handler() ignores RDMA_CM_EVENT_DEVICE_REMOVAL, so pending
nvme_rdma_wait_for_cm() callers are not woken and established controllers
are not deleted. Both nvme_rdma_alloc_queue() and nvme_rdma_free_queue()
also call rdma_destroy_id() before nvme_rdma_destroy_queue_ib(), allowing
cma_remove_one() to unblock while QPs, pooled CQ reservations, and PDs are
still live. Furthermore, nvme_rdma_remove_one() cannot see or wait for
controllers still inside nvme_rdma_create_ctrl() before they are added to
nvme_rdma_ctrl_list, nvme_rdma_free_dev() removes ndev from device_list
before calling ib_dealloc_pd(), and nvme_rdma_find_get_device() does not
reject devices being removed. As a result, unregistering an active device
can trigger WARNINGs in ib_cq_pool_cleanup(), ib_free_cq() (which returns
early and leaks the unlinked CQ when usecnt is non-zero),
rxe_pool_cleanup(), and rdma_restrack_clean().

Add per-ib_device lifetime tracking with a struct nvme_rdma_ib_dev client
data object (holding a kref, completion, and removing flag) allocated in
nvme_rdma_add_one(). Update nvme_rdma_find_get_device() to check under
device_list_mutex that client data exists and is not removing, match
existing entries by ib_device pointer, and take a reference on rdev when
creating a new nvme_rdma_device. In nvme_rdma_free_dev(), call
ib_dealloc_pd() before unlisting ndev and dropping the rdev reference so PD
teardown finishes before removal completes. In nvme_rdma_remove_one(), mark
rdev->removing, clear client data, delete controllers using the device via
nvme_rdma_ctrl_uses_dev(), flush nvme_delete_wq, drop the baseline rdev
reference, wait on rdev->done, and free rdev.

Handle RDMA_CM_EVENT_DEVICE_REMOVAL in nvme_rdma_cm_handler() with
nvme_rdma_device_removal() to mark rdev->removing under device_list_mutex,
call nvme_delete_ctrl() under nvme_rdma_ctrl_mutex only when the controller
is already on nvme_rdma_ctrl_list, and set cm_error = -ENODEV when
queue->cm_error is non-zero so pending nvme_rdma_wait_for_cm() callers fail
promptly without re-completing already established queues. Switch
nvme_rdma_free_ctrl() to list_del_init() so list_empty(&ctrl->list) stays
valid. In nvme_rdma_create_ctrl(), check nvme_rdma_ctrl_uses_removing_dev()
when adding the controller to nvme_rdma_ctrl_list and delete it if removal
raced with setup, and fail nvme_rdma_start_queue() with -ENODEV if the
queue's device is already removing. Keeping rdma_destroy_id() before
nvme_rdma_destroy_queue_ib() continues to fence CM callbacks while the rdev
completion barrier ensures queue resources and PDs are freed before
ib_cq_pool_cleanup() runs.

Also remove the redundant ctrl->device field, pairing
WRITE_ONCE()/READ_ONCE() on queue->device and ctrl->ctrl.queue_count so
nvme_rdma_supports_pci_p2pdma() and the queue-device scan helpers can
safely inspect queue devices under device_list_mutex (with
nvme_rdma_supports_pci_p2pdma() returning false if queues[0].device is
NULL). Finally, move ib_unregister_client() to the end of
nvme_rdma_cleanup_module(), after deleting all controllers and flushing
nvme_delete_wq, mirroring nvme_rdma_init_module() in reverse order so no
controller teardown or reconnect work can query client data after the
client is unregistered.

Fixes: e87a911fed07 ("nvme-rdma: use ib_client API to detect device removal")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+b1841123adfa0f7df095@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=b1841123adfa0f7df095
Link: https://syzkaller.appspot.com/ai_job?id=fe638b6c-80af-4141-962c-ff3abee0178a
To: "Jens Axboe" <axboe@kernel.dk>
To: "Christoph Hellwig" <hch@lst.de>
To: "Keith Busch" <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>
To: "Sagi Grimberg" <sagi@grimberg.me>
To: "Steve Wise" <swise@opengridcomputing.com>

---
diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index 32189fdfc..0e730aa7f 100644
--- a/drivers/nvme/host/rdma.c
+++ b/drivers/nvme/host/rdma.c
@@ -46,9 +46,16 @@ static LIST_HEAD_GUARDED(device_list, device_list_mutex);
 static DEFINE_MUTEX(nvme_rdma_ctrl_mutex);
 static LIST_HEAD_GUARDED(nvme_rdma_ctrl_list, nvme_rdma_ctrl_mutex);
 
+struct nvme_rdma_ib_dev {
+	struct kref		ref;
+	struct completion	done;
+	bool			removing;
+};
+
 struct nvme_rdma_device {
 	struct ib_device	*dev;
 	struct ib_pd		*pd;
+	struct nvme_rdma_ib_dev	*rdev;
 	struct kref		ref;
 	struct list_head	entry
 		__guarded_by(&device_list_mutex);
@@ -129,7 +136,6 @@ struct nvme_rdma_ctrl {
 		__guarded_by(&nvme_rdma_ctrl_mutex);
 
 	struct blk_mq_tag_set	admin_tag_set;
-	struct nvme_rdma_device	*device;
 
 	u32			max_fr_pages;
 
@@ -163,6 +169,7 @@ static void nvme_rdma_complete_rq(struct request *rq);
 
 static const struct blk_mq_ops nvme_rdma_mq_ops;
 static const struct blk_mq_ops nvme_rdma_admin_mq_ops;
+static struct ib_client nvme_rdma_ib_client;
 
 static inline int nvme_rdma_queue_idx(struct nvme_rdma_queue *queue)
 {
@@ -348,17 +355,33 @@ static int nvme_rdma_init_admin_hctx(struct blk_mq_hw_ctx *hctx, void *data,
 	return 0;
 }
 
+static void nvme_rdma_ib_dev_release(struct kref *ref)
+{
+	struct nvme_rdma_ib_dev *rdev =
+		container_of(ref, struct nvme_rdma_ib_dev, ref);
+
+	complete(&rdev->done);
+}
+
+static void nvme_rdma_ib_dev_put(struct nvme_rdma_ib_dev *rdev)
+{
+	kref_put(&rdev->ref, nvme_rdma_ib_dev_release);
+}
+
 static void nvme_rdma_free_dev(struct kref *ref)
 {
 	struct nvme_rdma_device *ndev =
 		container_of(ref, struct nvme_rdma_device, ref);
+	struct nvme_rdma_ib_dev *rdev = ndev->rdev;
+
+	ib_dealloc_pd(ndev->pd);
 
 	mutex_lock(&device_list_mutex);
 	list_del(&ndev->entry);
 	mutex_unlock(&device_list_mutex);
 
-	ib_dealloc_pd(ndev->pd);
 	kfree(ndev);
+	nvme_rdma_ib_dev_put(rdev);
 }
 
 static void nvme_rdma_dev_put(struct nvme_rdma_device *dev)
@@ -374,11 +397,16 @@ static int nvme_rdma_dev_get(struct nvme_rdma_device *dev)
 static struct nvme_rdma_device *
 nvme_rdma_find_get_device(struct rdma_cm_id *cm_id)
 {
+	struct nvme_rdma_ib_dev *rdev;
 	struct nvme_rdma_device *ndev;
 
 	mutex_lock(&device_list_mutex);
+	rdev = ib_get_client_data(cm_id->device, &nvme_rdma_ib_client);
+	if (!rdev || rdev->removing)
+		goto out_err;
+
 	list_for_each_entry(ndev, &device_list, entry) {
-		if (ndev->dev->node_guid == cm_id->device->node_guid &&
+		if (ndev->dev == cm_id->device &&
 		    nvme_rdma_dev_get(ndev))
 			goto out_unlock;
 	}
@@ -406,6 +434,8 @@ nvme_rdma_find_get_device(struct rdma_cm_id *cm_id)
 	if (ndev->num_inline_segments)
 		ndev->num_inline_segments--;
 	ndev->num_inline_segments = min(ndev->num_inline_segments, NVME_RDMA_MAX_INLINE_SEGMENTS);
+	ndev->rdev = rdev;
+	kref_get(&rdev->ref);
 	list_add(&ndev->entry, &device_list);
 out_unlock:
 	mutex_unlock(&device_list_mutex);
@@ -454,6 +484,7 @@ static void nvme_rdma_destroy_queue_ib(struct nvme_rdma_queue *queue)
 	nvme_rdma_free_ring(ibdev, queue->rsp_ring, queue->queue_size,
 			sizeof(struct nvme_completion), DMA_FROM_DEVICE);
 
+	WRITE_ONCE(queue->device, NULL);
 	nvme_rdma_dev_put(dev);
 }
 
@@ -498,18 +529,20 @@ static int nvme_rdma_create_cq(struct ib_device *ibdev,
 
 static int nvme_rdma_create_queue_ib(struct nvme_rdma_queue *queue)
 {
+	struct nvme_rdma_device *ndev;
 	struct ib_device *ibdev;
 	const int send_wr_factor = 3;			/* MR, SEND, INV */
 	const int cq_factor = send_wr_factor + 1;	/* + RECV */
 	int ret, pages_per_mr;
 
-	queue->device = nvme_rdma_find_get_device(queue->cm_id);
-	if (!queue->device) {
+	ndev = nvme_rdma_find_get_device(queue->cm_id);
+	if (!ndev) {
 		dev_err(queue->cm_id->device->dev.parent,
 			"no client data found!\n");
 		return -ECONNREFUSED;
 	}
-	ibdev = queue->device->dev;
+	WRITE_ONCE(queue->device, ndev);
+	ibdev = ndev->dev;
 
 	/* +1 for ib_drain_qp */
 	queue->cq_size = cq_factor * queue->queue_size + 1;
@@ -572,7 +605,8 @@ static int nvme_rdma_create_queue_ib(struct nvme_rdma_queue *queue)
 out_destroy_ib_cq:
 	nvme_rdma_free_cq(queue);
 out_put_dev:
-	nvme_rdma_dev_put(queue->device);
+	WRITE_ONCE(queue->device, NULL);
+	nvme_rdma_dev_put(ndev);
 	return ret;
 }
 
@@ -684,7 +718,9 @@ static int nvme_rdma_start_queue(struct nvme_rdma_ctrl *ctrl, int idx)
 	struct nvme_rdma_queue *queue = &ctrl->queues[idx];
 	int ret;
 
-	if (idx)
+	if (READ_ONCE(queue->device->rdev->removing))
+		ret = -ENODEV;
+	else if (idx)
 		ret = nvmf_connect_io_queue(&ctrl->ctrl, idx);
 	else
 		ret = nvmf_connect_admin_queue(&ctrl->ctrl);
@@ -784,7 +820,8 @@ static void nvme_rdma_destroy_admin_queue(struct nvme_rdma_ctrl *ctrl)
 {
 	if (ctrl->async_event_sqe.data) {
 		cancel_work_sync(&ctrl->ctrl.async_event_work);
-		nvme_rdma_free_qe(ctrl->device->dev, &ctrl->async_event_sqe,
+		nvme_rdma_free_qe(ctrl->queues[0].device->dev,
+				&ctrl->async_event_sqe,
 				sizeof(struct nvme_command), DMA_TO_DEVICE);
 		ctrl->async_event_sqe.data = NULL;
 	}
@@ -794,6 +831,7 @@ static void nvme_rdma_destroy_admin_queue(struct nvme_rdma_ctrl *ctrl)
 static int nvme_rdma_configure_admin_queue(struct nvme_rdma_ctrl *ctrl,
 		bool new)
 {
+	struct nvme_rdma_device *ndev;
 	bool pi_capable = false;
 	int error;
 
@@ -802,15 +840,15 @@ static int nvme_rdma_configure_admin_queue(struct nvme_rdma_ctrl *ctrl,
 	if (error)
 		return error;
 
-	ctrl->device = ctrl->queues[0].device;
-	ctrl->ctrl.numa_node = ibdev_to_node(ctrl->device->dev);
+	ndev = ctrl->queues[0].device;
+	ctrl->ctrl.numa_node = ibdev_to_node(ndev->dev);
 
 	/* T10-PI support */
-	if (ctrl->device->dev->attrs.kernel_cap_flags &
+	if (ndev->dev->attrs.kernel_cap_flags &
 	    IBK_INTEGRITY_HANDOVER)
 		pi_capable = true;
 
-	ctrl->max_fr_pages = nvme_rdma_get_max_fr_pages(ctrl->device->dev,
+	ctrl->max_fr_pages = nvme_rdma_get_max_fr_pages(ndev->dev,
 							pi_capable);
 
 	/*
@@ -818,7 +856,7 @@ static int nvme_rdma_configure_admin_queue(struct nvme_rdma_ctrl *ctrl,
 	 * It's safe, since any change in the underlying RDMA device will issue
 	 * error recovery and queue re-creation.
 	 */
-	error = nvme_rdma_alloc_qe(ctrl->device->dev, &ctrl->async_event_sqe,
+	error = nvme_rdma_alloc_qe(ndev->dev, &ctrl->async_event_sqe,
 			sizeof(struct nvme_command), DMA_TO_DEVICE);
 	if (error)
 		goto out_free_queue;
@@ -867,7 +905,7 @@ static int nvme_rdma_configure_admin_queue(struct nvme_rdma_ctrl *ctrl,
 		nvme_remove_admin_tag_set(&ctrl->ctrl);
 out_free_async_qe:
 	if (ctrl->async_event_sqe.data) {
-		nvme_rdma_free_qe(ctrl->device->dev, &ctrl->async_event_sqe,
+		nvme_rdma_free_qe(ndev->dev, &ctrl->async_event_sqe,
 			sizeof(struct nvme_command), DMA_TO_DEVICE);
 		ctrl->async_event_sqe.data = NULL;
 	}
@@ -891,7 +929,7 @@ static int nvme_rdma_configure_io_queues(struct nvme_rdma_ctrl *ctrl, bool new)
 		return -ENOMEM;
 	}
 
-	ctrl->ctrl.queue_count = nr_io_queues + 1;
+	WRITE_ONCE(ctrl->ctrl.queue_count, nr_io_queues + 1);
 	dev_info(ctrl->ctrl.device, "creating %d I/O queues.\n", nr_io_queues);
 	nvmf_set_io_queues(ctrl->ctrl.opts, nr_io_queues, ctrl->io_queues);
 
@@ -1004,7 +1042,7 @@ static void nvme_rdma_free_ctrl(struct nvme_ctrl *nctrl)
 		goto free_ctrl;
 
 	mutex_lock(&nvme_rdma_ctrl_mutex);
-	list_del(&ctrl->list);
+	list_del_init(&ctrl->list);
 	mutex_unlock(&nvme_rdma_ctrl_mutex);
 
 	nvmf_free_options(nctrl->opts);
@@ -1917,6 +1955,24 @@ static int nvme_rdma_route_resolved(struct nvme_rdma_queue *queue)
 	return 0;
 }
 
+static void nvme_rdma_device_removal(struct rdma_cm_id *cm_id,
+		struct nvme_rdma_queue *queue)
+{
+	struct nvme_rdma_ctrl *ctrl = queue->ctrl;
+	struct nvme_rdma_ib_dev *rdev;
+
+	mutex_lock(&device_list_mutex);
+	rdev = ib_get_client_data(cm_id->device, &nvme_rdma_ib_client);
+	if (rdev)
+		WRITE_ONCE(rdev->removing, true);
+	mutex_unlock(&device_list_mutex);
+
+	mutex_lock(&nvme_rdma_ctrl_mutex);
+	if (!list_empty(&ctrl->list))
+		nvme_delete_ctrl(&ctrl->ctrl);
+	mutex_unlock(&nvme_rdma_ctrl_mutex);
+}
+
 static int nvme_rdma_cm_handler(struct rdma_cm_id *cm_id,
 		struct rdma_cm_event *ev)
 {
@@ -1958,7 +2014,9 @@ static int nvme_rdma_cm_handler(struct rdma_cm_id *cm_id,
 		nvme_rdma_error_recovery(queue->ctrl);
 		break;
 	case RDMA_CM_EVENT_DEVICE_REMOVAL:
-		/* device removal is handled via the ib_client API */
+		nvme_rdma_device_removal(cm_id, queue);
+		if (queue->cm_error)
+			cm_error = -ENODEV;
 		break;
 	default:
 		dev_err(queue->ctrl->ctrl.device,
@@ -2228,8 +2286,16 @@ static void nvme_rdma_reset_ctrl_work(struct work_struct *work)
 static bool nvme_rdma_supports_pci_p2pdma(struct nvme_ctrl *ctrl)
 {
 	struct nvme_rdma_ctrl *r_ctrl = to_rdma_ctrl(ctrl);
+	struct nvme_rdma_device *ndev;
+	bool supported = false;
 
-	return ib_dma_pci_p2p_dma_supported(r_ctrl->device->dev);
+	mutex_lock(&device_list_mutex);
+	ndev = READ_ONCE(r_ctrl->queues[0].device);
+	if (ndev)
+		supported = ib_dma_pci_p2p_dma_supported(ndev->dev);
+	mutex_unlock(&device_list_mutex);
+
+	return supported;
 }
 
 static const struct nvme_ctrl_ops nvme_rdma_ctrl_ops = {
@@ -2358,6 +2424,49 @@ static struct nvme_rdma_ctrl *nvme_rdma_alloc_ctrl(struct device *dev,
 	return ERR_PTR(ret);
 }
 
+static bool nvme_rdma_ctrl_uses_dev(struct nvme_rdma_ctrl *ctrl,
+		struct ib_device *ib_device)
+{
+	unsigned int queue_count = READ_ONCE(ctrl->ctrl.queue_count);
+	unsigned int i;
+	bool found = false;
+
+	mutex_lock(&device_list_mutex);
+	for (i = 0; i < queue_count; i++) {
+		struct nvme_rdma_device *ndev =
+			READ_ONCE(ctrl->queues[i].device);
+
+		if (ndev && ndev->dev == ib_device) {
+			found = true;
+			break;
+		}
+	}
+	mutex_unlock(&device_list_mutex);
+
+	return found;
+}
+
+static bool nvme_rdma_ctrl_uses_removing_dev(struct nvme_rdma_ctrl *ctrl)
+{
+	unsigned int queue_count = READ_ONCE(ctrl->ctrl.queue_count);
+	unsigned int i;
+	bool removing = false;
+
+	mutex_lock(&device_list_mutex);
+	for (i = 0; i < queue_count; i++) {
+		struct nvme_rdma_device *ndev =
+			READ_ONCE(ctrl->queues[i].device);
+
+		if (ndev && READ_ONCE(ndev->rdev->removing)) {
+			removing = true;
+			break;
+		}
+	}
+	mutex_unlock(&device_list_mutex);
+
+	return removing;
+}
+
 static struct nvme_ctrl *nvme_rdma_create_ctrl(struct device *dev,
 		struct nvmf_ctrl_options *opts)
 {
@@ -2385,6 +2494,8 @@ static struct nvme_ctrl *nvme_rdma_create_ctrl(struct device *dev,
 
 	mutex_lock(&nvme_rdma_ctrl_mutex);
 	list_add_tail(&ctrl->list, &nvme_rdma_ctrl_list);
+	if (nvme_rdma_ctrl_uses_removing_dev(ctrl))
+		nvme_delete_ctrl(&ctrl->ctrl);
 	mutex_unlock(&nvme_rdma_ctrl_mutex);
 
 	return &ctrl->ctrl;
@@ -2409,39 +2520,54 @@ static struct nvmf_transport_ops nvme_rdma_transport = {
 	.create_ctrl	= nvme_rdma_create_ctrl,
 };
 
+static int nvme_rdma_add_one(struct ib_device *ib_device)
+{
+	struct nvme_rdma_ib_dev *rdev;
+
+	rdev = kzalloc_obj(*rdev);
+	if (!rdev)
+		return -ENOMEM;
+
+	kref_init(&rdev->ref);
+	init_completion(&rdev->done);
+
+	mutex_lock(&device_list_mutex);
+	ib_set_client_data(ib_device, &nvme_rdma_ib_client, rdev);
+	mutex_unlock(&device_list_mutex);
+
+	return 0;
+}
+
 static void nvme_rdma_remove_one(struct ib_device *ib_device, void *client_data)
 {
+	struct nvme_rdma_ib_dev *rdev = client_data;
 	struct nvme_rdma_ctrl *ctrl;
-	struct nvme_rdma_device *ndev;
-	bool found = false;
 
 	mutex_lock(&device_list_mutex);
-	list_for_each_entry(ndev, &device_list, entry) {
-		if (ndev->dev == ib_device) {
-			found = true;
-			break;
-		}
-	}
+	WRITE_ONCE(rdev->removing, true);
+	ib_set_client_data(ib_device, &nvme_rdma_ib_client, NULL);
 	mutex_unlock(&device_list_mutex);
 
-	if (!found)
-		return;
-
 	/* Delete all controllers using this device */
 	mutex_lock(&nvme_rdma_ctrl_mutex);
 	list_for_each_entry(ctrl, &nvme_rdma_ctrl_list, list) {
-		if (ctrl->device->dev != ib_device)
+		if (!nvme_rdma_ctrl_uses_dev(ctrl, ib_device))
 			continue;
 		nvme_delete_ctrl(&ctrl->ctrl);
 	}
 	mutex_unlock(&nvme_rdma_ctrl_mutex);
 
 	flush_workqueue(nvme_delete_wq);
+
+	nvme_rdma_ib_dev_put(rdev);
+	wait_for_completion(&rdev->done);
+	kfree(rdev);
 }
 
 static struct ib_client nvme_rdma_ib_client = {
 	.name   = "nvme_rdma",
-	.remove = nvme_rdma_remove_one
+	.add    = nvme_rdma_add_one,
+	.remove = nvme_rdma_remove_one,
 };
 
 static int __init nvme_rdma_init_module(void)
@@ -2468,13 +2594,14 @@ static void __exit nvme_rdma_cleanup_module(void)
 	struct nvme_rdma_ctrl *ctrl;
 
 	nvmf_unregister_transport(&nvme_rdma_transport);
-	ib_unregister_client(&nvme_rdma_ib_client);
 
 	mutex_lock(&nvme_rdma_ctrl_mutex);
 	list_for_each_entry(ctrl, &nvme_rdma_ctrl_list, list)
 		nvme_delete_ctrl(&ctrl->ctrl);
 	mutex_unlock(&nvme_rdma_ctrl_mutex);
 	flush_workqueue(nvme_delete_wq);
+
+	ib_unregister_client(&nvme_rdma_ib_client);
 }
 
 module_init(nvme_rdma_init_module);


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
