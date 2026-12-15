Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346533;
	b=WkYPZu7+M3ipNWgF8xSxnAH32qVPyBrrsAk2P0zRAc1N5DE1NGNdizo4L6bJPWQvcnXD
	 6pn2QMHFJffLMht7L796a7n4lhrsP6hcBoWPdnYYdrXf7j+geW19Ri/40/kS+iX4yDqFK
	 5wWc5tlVgT3G+WDEo4ffGfm7i+yTym9KFx8e/CGIq03N/F4dHHnRO0ZymZjeSJy5tUko/
	 IQiWXVZwRe16P1ejRpkXBghi8iSxV6xxOBVQ1oTBFwx+PSAPrjZ0jB8C/LWhmsGWH+HNU
	 Nr1bjDL6q1QHWo7qUqE1dhn2ZvUJVPTiKerhIkCnT6MQtde7G+DgtaGmVZTYI1fi9wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=4Ude9NljdZFauZond+4C43bGIMUKveesvHFAV8PuJl0=;
	b=2FtGAe4O8aWbMGwKAmzdD7RZG4pp/JHbDk5uJrp50ftjUPUxmvYPJmDKplX/zNten0C1
	 EdYU+sjnJnN7w+9QJdjy647boO39vhlNaa7TV8U1uwp69+EXV2rABQhqDVaaV5UvPrbnz
	 6fIc20uAm3URifOxq6j3Or5uxTg/ENBl3DQRc3QylMheV4kMMxGsdnafqC9H0flSwR1oB
	 ULZ4MqK+5ODUxmyHwd1BLkRLcYI5tmu+GGu2bPArXmk5oyPQdWK0X+GwkrIqcsGeqPyIg
	 +Akf17I2biDEYU3u+m2ej0rkbpU0rv6G/gbCqmTQvb4jKL6dxBjBN0gU9/ygBVJGCzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ituHGZce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9E34E606A68B
	for <syzbot@lists.linux.dev>; Tue, 15 Dec 2026 14:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ituHGZce
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5ECE61F00936;
	Tue, 15 Dec 2026 14:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346533;
	bh=4Ude9NljdZFauZond+4C43bGIMUKveesvHFAV8PuJl0=;
	h=From:To:Cc:Subject:Date;
	b=ituHGZcefUXda4OAJ8po3f4MsUh6XQTBUseOyFM4VrN9gouA7T0vZ+8SLU0wXl/xd
	 TJ/8TyRRQggMDW1MEhon8c5gtBtaSYzGCIjJriYz3wW4u/gLJ5yig3wx7DG5PfuzBm
	 Dyf64JvH+5FirWez8onz4wRF1uwFNppGdDEoYDR4/l3HLIejvy+YyAjKZzz57VtCJJ
	 5RELMFbgdzLeSJkAQztENwpiJZdhEobO8xLbgk1xPYELCr4rWSEUeKv4B49WtGC8vD
	 +sPawDkD+FNwnqlcBPeu98fzDjw63ieZEa/HxgzNLwRX0Gc0L+nqUbtc9eq26uhy/N
	 nJivPV2LaXQDg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: mc, v4l2: fix request object unbind race on teardown
Message-ID: <c365569f-8a44-405f-9bf6-855a01f35993@mail.kernel.org>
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
Date: Tue, 15 Dec 2026 14:55:33 +0000 (UTC)

A request-scoped struct v4l2_ctrl_handler is linked into two separate lists
with independent owners: req->objects on the media_request and requests on
the parent main v4l2_ctrl_handler. Closing the request fd
(media_request_release() -> media_request_clean()) and freeing the main
control handler (v4l2_ctrl_handler_free() ->
v4l2_ctrl_handler_free_request()) can race concurrently on the same
media_request_object. Because media_request_object_unbind() reads obj->req
without re-checking it under req->lock and returns void while callers
unconditionally call media_request_object_put(), both teardown paths can
try to delete and put the same object, triggering list_del corruption
(kernel BUG at lib/list_debug.c:58) and potential use-after-free of the
object, req, or main handler. In addition, media_request_clean() and
v4l2_ctrl_handler_free_request() walk req->objects and hdl->requests
without locking, and media_request_object_unbind() could decrement
req->num_incomplete_objects for an already-completed object while the
request is still queued.

Make media_request_object_unbind() return bool and synchronize obj->req
updates with READ_ONCE/WRITE_ONCE and an obj->req != req check under
req->lock, unlinking via list_del_init() so only the winning caller invokes
ops->unbind() and drops the bound object reference; update callers in
mc-request.c, v4l2-ctrls-request.c, and videobuf2-core.c accordingly. Hoist
the obj->completed check in media_request_object_unbind() to avoid
decrementing req->num_incomplete_objects when unbinding a completed object,
and apply the same obj->req validation in media_request_object_complete().
Protect the state transition to MEDIA_REQUEST_STATE_CLEANING in
media_request_release() with req->lock and drain req->objects in
media_request_clean() under req->lock by taking a temporary reference with
media_request_object_get() before unlocking to unbind.

Add a dedicated requests_lock spinlock and main_hdl pointer to struct
v4l2_ctrl_handler to serialize list membership, request_is_queued, and
detachment across v4l2_ctrl_handler_free_request(),
v4l2_ctrl_request_bind(), v4l2_ctrl_request_queue(),
v4l2_ctrl_request_unbind(), and v4l2_ctrl_request_complete(), using
child-to-parent lock nesting where both handlers are locked. In
v4l2_ctrl_handler_free_request(), drain hdl->requests under lock, pin the
child handler and clear its main_hdl pointer, and acquire a temporary
reference on req with media_request_get_unless_zero() before dropping
requests_lock to unbind. Acquire the caller's object reference in
v4l2_ctrl_request_bind() before publishing the handler on
main_hdl->requests, and drop the redundant second
media_request_object_find() lookup in v4l2_ctrl_request_complete().

Fixes: 6fa6f831f095 ("media: v4l2-ctrls: add core request support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+df088ca5706662932a26@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=df088ca5706662932a26
Link: https://syzkaller.appspot.com/ai_job?id=0713834a-d2f9-4516-a0fe-b9903dd2733e
To: "Laurent Pinchart" <laurent.pinchart@ideasonboard.com>
To: <linux-media@vger.kernel.org>
To: "Marek Szyprowski" <m.szyprowski@samsung.com>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Sakari Ailus" <sakari.ailus@linux.intel.com>
To: "Tomasz Figa" <tfiga@chromium.org>
To: "Hans Verkuil" <hans.verkuil@cisco.com>
Cc: "Hans Verkuil" <hverkuil+cisco@kernel.org>
Cc: "Sergey Shtylyov" <s.shtylyov@auroraos.dev>

---
diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index bc432b8dd..a3211edae 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1256,8 +1256,8 @@ void vb2_buffer_done(struct vb2_buffer *vb, enum vb2_buffer_state state)
 	atomic_dec(&q->owned_by_drv_count);
 
 	if (state != VB2_BUF_STATE_QUEUED && vb->req_obj.req) {
-		media_request_object_unbind(&vb->req_obj);
-		media_request_object_put(&vb->req_obj);
+		if (media_request_object_unbind(&vb->req_obj))
+			media_request_object_put(&vb->req_obj);
 	}
 
 	spin_unlock_irqrestore(&q->done_lock, flags);
@@ -1811,8 +1811,8 @@ static void __vb2_buf_cancel(struct vb2_buffer *vb)
 	__vb2_dqbuf(vb);
 
 	if (vb->req_obj.req) {
-		media_request_object_unbind(&vb->req_obj);
-		media_request_object_put(&vb->req_obj);
+		if (media_request_object_unbind(&vb->req_obj))
+			media_request_object_put(&vb->req_obj);
 	}
 	if (vb->request)
 		media_request_put(vb->request);
@@ -2273,8 +2273,8 @@ int vb2_core_dqbuf(struct vb2_queue *q, unsigned int *pindex, void *pb,
 	__vb2_dqbuf(vb);
 
 	if (WARN_ON(vb->req_obj.req)) {
-		media_request_object_unbind(&vb->req_obj);
-		media_request_object_put(&vb->req_obj);
+		if (media_request_object_unbind(&vb->req_obj))
+			media_request_object_put(&vb->req_obj);
 	}
 	if (vb->request)
 		media_request_put(vb->request);
diff --git a/drivers/media/mc/mc-request.c b/drivers/media/mc/mc-request.c
index e1387f039..cf2b34f0e 100644
--- a/drivers/media/mc/mc-request.c
+++ b/drivers/media/mc/mc-request.c
@@ -38,23 +38,36 @@ media_request_state_str(enum media_request_state state)
 
 static void media_request_clean(struct media_request *req)
 {
-	struct media_request_object *obj, *obj_safe;
+	struct media_request_object *obj;
+	unsigned long flags;
 
 	/* Just a sanity check. No other code path is allowed to change this. */
 	WARN_ON(req->state != MEDIA_REQUEST_STATE_CLEANING);
 	WARN_ON(req->updating_count);
 	WARN_ON(req->access_count);
 
-	list_for_each_entry_safe(obj, obj_safe, &req->objects, list) {
-		media_request_object_unbind(obj);
+	for (;;) {
+		spin_lock_irqsave(&req->lock, flags);
+		obj = list_first_entry_or_null(&req->objects,
+					       struct media_request_object,
+					       list);
+		if (!obj) {
+			req->updating_count = 0;
+			req->access_count = 0;
+			WARN_ON(req->num_incomplete_objects);
+			req->num_incomplete_objects = 0;
+			req->manual_completion = false;
+			spin_unlock_irqrestore(&req->lock, flags);
+			break;
+		}
+		media_request_object_get(obj);
+		spin_unlock_irqrestore(&req->lock, flags);
+
+		if (media_request_object_unbind(obj))
+			media_request_object_put(obj);
 		media_request_object_put(obj);
 	}
 
-	req->updating_count = 0;
-	req->access_count = 0;
-	WARN_ON(req->num_incomplete_objects);
-	req->num_incomplete_objects = 0;
-	req->manual_completion = false;
 	wake_up_interruptible_all(&req->poll_wait);
 }
 
@@ -63,11 +76,13 @@ static void media_request_release(struct kref *kref)
 	struct media_request *req =
 		container_of(kref, struct media_request, kref);
 	struct media_device *mdev = req->mdev;
+	unsigned long flags;
 
 	dev_dbg(mdev->dev, "request: release %s\n", req->debug_str);
 
-	/* No other users, no need for a spinlock */
+	spin_lock_irqsave(&req->lock, flags);
 	req->state = MEDIA_REQUEST_STATE_CLEANING;
+	spin_unlock_irqrestore(&req->lock, flags);
 
 	media_request_clean(req);
 
@@ -413,7 +428,7 @@ int media_request_object_bind(struct media_request *req,
 		    req->state != MEDIA_REQUEST_STATE_QUEUED))
 		goto unlock;
 
-	obj->req = req;
+	WRITE_ONCE(obj->req, req);
 	obj->ops = ops;
 	obj->priv = priv;
 	obj->mdev = req->mdev;
@@ -432,18 +447,22 @@ int media_request_object_bind(struct media_request *req,
 }
 EXPORT_SYMBOL_GPL(media_request_object_bind);
 
-void media_request_object_unbind(struct media_request_object *obj)
+bool media_request_object_unbind(struct media_request_object *obj)
 {
-	struct media_request *req = obj->req;
+	struct media_request *req = READ_ONCE(obj->req);
 	unsigned long flags;
 	bool completed = false;
 
-	if (WARN_ON(!req))
-		return;
+	if (!req)
+		return false;
 
 	spin_lock_irqsave(&req->lock, flags);
-	list_del(&obj->list);
-	obj->req = NULL;
+	if (obj->req != req) {
+		spin_unlock_irqrestore(&req->lock, flags);
+		return false;
+	}
+	list_del_init(&obj->list);
+	WRITE_ONCE(obj->req, NULL);
 
 	if (req->state == MEDIA_REQUEST_STATE_COMPLETE)
 		goto unlock;
@@ -451,11 +470,8 @@ void media_request_object_unbind(struct media_request_object *obj)
 	if (WARN_ON(req->state == MEDIA_REQUEST_STATE_VALIDATING))
 		goto unlock;
 
-	if (req->state == MEDIA_REQUEST_STATE_CLEANING) {
-		if (!obj->completed)
-			req->num_incomplete_objects--;
+	if (obj->completed)
 		goto unlock;
-	}
 
 	if (WARN_ON(!req->num_incomplete_objects))
 		goto unlock;
@@ -474,17 +490,21 @@ void media_request_object_unbind(struct media_request_object *obj)
 		obj->ops->unbind(obj);
 	if (completed)
 		media_request_put(req);
+	return true;
 }
 EXPORT_SYMBOL_GPL(media_request_object_unbind);
 
 void media_request_object_complete(struct media_request_object *obj)
 {
-	struct media_request *req = obj->req;
+	struct media_request *req = READ_ONCE(obj->req);
 	unsigned long flags;
 	bool completed = false;
 
+	if (!req)
+		return;
+
 	spin_lock_irqsave(&req->lock, flags);
-	if (obj->completed)
+	if (obj->req != req || obj->completed)
 		goto unlock;
 	obj->completed = true;
 	if (WARN_ON(!req->num_incomplete_objects) ||
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-request.c b/drivers/media/v4l2-core/v4l2-ctrls-request.c
index 5c2fc767c..29a2e170e 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-request.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-request.c
@@ -21,22 +21,24 @@ void v4l2_ctrl_handler_init_request(struct v4l2_ctrl_handler *hdl)
 	INIT_LIST_HEAD(&hdl->requests);
 	INIT_LIST_HEAD(&hdl->requests_queued);
 	hdl->request_is_queued = false;
+	hdl->main_hdl = NULL;
+	spin_lock_init(&hdl->requests_lock);
 	media_request_object_init(&hdl->req_obj);
 }
 
 /* Free the request-related fields in a control handler */
 void v4l2_ctrl_handler_free_request(struct v4l2_ctrl_handler *hdl)
 {
-	struct v4l2_ctrl_handler *req, *next_req;
+	struct v4l2_ctrl_handler *req_hdl;
+	unsigned long flags;
 
 	/*
-	 * Do nothing if this isn't the main handler or the main
-	 * handler is not used in any request.
+	 * Do nothing if this isn't the main handler.
 	 *
 	 * The main handler can be identified by having a NULL ops pointer in
 	 * the request object.
 	 */
-	if (hdl->req_obj.ops || list_empty(&hdl->requests))
+	if (hdl->req_obj.ops)
 		return;
 
 	/*
@@ -44,9 +46,44 @@ void v4l2_ctrl_handler_free_request(struct v4l2_ctrl_handler *hdl)
 	 * outstanding requests, then unbind and put those objects before
 	 * freeing the main handler.
 	 */
-	list_for_each_entry_safe(req, next_req, &hdl->requests, requests) {
-		media_request_object_unbind(&req->req_obj);
-		media_request_object_put(&req->req_obj);
+	for (;;) {
+		struct media_request *req = NULL;
+
+		spin_lock_irqsave(&hdl->requests_lock, flags);
+		req_hdl = list_first_entry_or_null(&hdl->requests,
+						   struct v4l2_ctrl_handler,
+						   requests);
+		if (req_hdl)
+			media_request_object_get(&req_hdl->req_obj);
+		spin_unlock_irqrestore(&hdl->requests_lock, flags);
+
+		if (!req_hdl)
+			break;
+
+		spin_lock_irqsave(&req_hdl->requests_lock, flags);
+		if (req_hdl->main_hdl == hdl) {
+			spin_lock_nested(&hdl->requests_lock,
+					 SINGLE_DEPTH_NESTING);
+			list_del_init(&req_hdl->requests);
+			if (req_hdl->request_is_queued) {
+				list_del_init(&req_hdl->requests_queued);
+				req_hdl->request_is_queued = false;
+			}
+			req_hdl->main_hdl = NULL;
+			spin_unlock(&hdl->requests_lock);
+
+			req = READ_ONCE(req_hdl->req_obj.req);
+			if (req && !media_request_get_unless_zero(req))
+				req = NULL;
+		}
+		spin_unlock_irqrestore(&req_hdl->requests_lock, flags);
+
+		if (req) {
+			if (media_request_object_unbind(&req_hdl->req_obj))
+				media_request_object_put(&req_hdl->req_obj);
+			media_request_put(req);
+		}
+		media_request_object_put(&req_hdl->req_obj);
 	}
 }
 
@@ -84,27 +121,42 @@ static void v4l2_ctrl_request_queue(struct media_request_object *obj)
 {
 	struct v4l2_ctrl_handler *hdl =
 		container_of(obj, struct v4l2_ctrl_handler, req_obj);
-	struct v4l2_ctrl_handler *main_hdl = obj->priv;
-
-	mutex_lock(main_hdl->lock);
-	list_add_tail(&hdl->requests_queued, &main_hdl->requests_queued);
-	hdl->request_is_queued = true;
-	mutex_unlock(main_hdl->lock);
+	struct v4l2_ctrl_handler *main_hdl;
+	unsigned long flags;
+
+	spin_lock_irqsave(&hdl->requests_lock, flags);
+	main_hdl = hdl->main_hdl;
+	if (main_hdl) {
+		spin_lock_nested(&main_hdl->requests_lock,
+				 SINGLE_DEPTH_NESTING);
+		list_add_tail(&hdl->requests_queued, &main_hdl->requests_queued);
+		hdl->request_is_queued = true;
+		spin_unlock(&main_hdl->requests_lock);
+	}
+	spin_unlock_irqrestore(&hdl->requests_lock, flags);
 }
 
 static void v4l2_ctrl_request_unbind(struct media_request_object *obj)
 {
 	struct v4l2_ctrl_handler *hdl =
 		container_of(obj, struct v4l2_ctrl_handler, req_obj);
-	struct v4l2_ctrl_handler *main_hdl = obj->priv;
-
-	mutex_lock(main_hdl->lock);
-	list_del_init(&hdl->requests);
-	if (hdl->request_is_queued) {
-		list_del_init(&hdl->requests_queued);
-		hdl->request_is_queued = false;
+	struct v4l2_ctrl_handler *main_hdl;
+	unsigned long flags;
+
+	spin_lock_irqsave(&hdl->requests_lock, flags);
+	main_hdl = hdl->main_hdl;
+	if (main_hdl) {
+		spin_lock_nested(&main_hdl->requests_lock,
+				 SINGLE_DEPTH_NESTING);
+		list_del_init(&hdl->requests);
+		if (hdl->request_is_queued) {
+			list_del_init(&hdl->requests_queued);
+			hdl->request_is_queued = false;
+		}
+		hdl->main_hdl = NULL;
+		spin_unlock(&main_hdl->requests_lock);
 	}
-	mutex_unlock(main_hdl->lock);
+	spin_unlock_irqrestore(&hdl->requests_lock, flags);
 }
 
 static void v4l2_ctrl_request_release(struct media_request_object *obj)
@@ -151,18 +203,24 @@ static int v4l2_ctrl_request_bind(struct media_request *req,
 				  struct v4l2_ctrl_handler *hdl,
 				  struct v4l2_ctrl_handler *from)
 {
+	unsigned long flags;
 	int ret;
 
 	ret = v4l2_ctrl_request_clone(hdl, from);
 
 	if (!ret) {
+		spin_lock_irqsave(&hdl->requests_lock, flags);
 		ret = media_request_object_bind(req, &req_ops,
 						from, false, &hdl->req_obj);
 		if (!ret) {
-			mutex_lock(from->lock);
+			spin_lock_nested(&from->requests_lock,
+					 SINGLE_DEPTH_NESTING);
+			media_request_object_get(&hdl->req_obj);
+			hdl->main_hdl = from;
 			list_add_tail(&hdl->requests, &from->requests);
-			mutex_unlock(from->lock);
+			spin_unlock(&from->requests_lock);
 		}
+		spin_unlock_irqrestore(&hdl->requests_lock, flags);
 	}
 	return ret;
 }
@@ -212,7 +270,6 @@ v4l2_ctrls_find_req_obj(struct v4l2_ctrl_handler *hdl,
 		return ERR_PTR(ret);
 	}
 
-	media_request_object_get(obj);
 	return obj;
 }
 
@@ -327,6 +384,7 @@ void v4l2_ctrl_request_complete(struct media_request *req,
 	struct media_request_object *obj;
 	struct v4l2_ctrl_handler *hdl;
 	struct v4l2_ctrl_ref *ref;
+	unsigned long flags;
 
 	if (!req || !main_hdl)
 		return;
@@ -348,12 +406,20 @@ void v4l2_ctrl_request_complete(struct media_request *req,
 		ret = v4l2_ctrl_handler_init(hdl, (main_hdl->nr_of_buckets - 1) * 8);
 		if (!ret)
 			ret = v4l2_ctrl_request_bind(req, hdl, main_hdl);
-		if (ret)
-			goto error;
-		hdl->request_is_queued = true;
-		obj = media_request_object_find(req, &req_ops, main_hdl);
-		if (!obj)
-			goto error;
+		if (ret) {
+			v4l2_ctrl_handler_free(hdl);
+			kfree(hdl);
+			return;
+		}
+		spin_lock_irqsave(&hdl->requests_lock, flags);
+		if (hdl->main_hdl == main_hdl) {
+			spin_lock_nested(&main_hdl->requests_lock,
+					 SINGLE_DEPTH_NESTING);
+			hdl->request_is_queued = true;
+			spin_unlock(&main_hdl->requests_lock);
+		}
+		spin_unlock_irqrestore(&hdl->requests_lock, flags);
+		obj = &hdl->req_obj;
 	}
 	hdl = container_of(obj, struct v4l2_ctrl_handler, req_obj);
 
@@ -381,18 +447,18 @@ void v4l2_ctrl_request_complete(struct media_request *req,
 		v4l2_ctrl_unlock(ctrl);
 	}
 
-	mutex_lock(main_hdl->lock);
-	WARN_ON(!hdl->request_is_queued);
-	list_del_init(&hdl->requests_queued);
-	hdl->request_is_queued = false;
-	mutex_unlock(main_hdl->lock);
+	spin_lock_irqsave(&hdl->requests_lock, flags);
+	if (hdl->main_hdl == main_hdl) {
+		spin_lock_nested(&main_hdl->requests_lock,
+				 SINGLE_DEPTH_NESTING);
+		WARN_ON(!hdl->request_is_queued);
+		list_del_init(&hdl->requests_queued);
+		hdl->request_is_queued = false;
+		spin_unlock(&main_hdl->requests_lock);
+	}
+	spin_unlock_irqrestore(&hdl->requests_lock, flags);
 	media_request_object_complete(obj);
 	media_request_object_put(obj);
-	return;
-
-error:
-	v4l2_ctrl_handler_free(hdl);
-	kfree(hdl);
 }
 EXPORT_SYMBOL(v4l2_ctrl_request_complete);
 
diff --git a/include/media/media-request.h b/include/media/media-request.h
index 43ed18c11..1250811eb 100644
--- a/include/media/media-request.h
+++ b/include/media/media-request.h
@@ -183,6 +183,20 @@ static inline void media_request_get(struct media_request *req)
 	kref_get(&req->kref);
 }
 
+/**
+ * media_request_get_unless_zero - Get the media request unless refcount is 0
+ *
+ * @req: The media request
+ *
+ * Get the media request if its reference count is non-zero. Returns true if a
+ * reference was acquired, false otherwise.
+ */
+static inline bool __must_check
+media_request_get_unless_zero(struct media_request *req)
+{
+	return kref_get_unless_zero(&req->kref);
+}
+
 /**
  * media_request_put - Put the media request
  *
@@ -260,6 +274,12 @@ static inline void media_request_get(struct media_request *req)
 {
 }
 
+static inline bool __must_check
+media_request_get_unless_zero(struct media_request *req)
+{
+	return false;
+}
+
 static inline void media_request_put(struct media_request *req)
 {
 }
@@ -402,8 +422,12 @@ int media_request_object_bind(struct media_request *req,
  * @obj: The object
  *
  * Unbind the media request object from the request.
+ *
+ * Return: true if the object was bound and unbound by this call (in which case
+ * the caller is responsible for dropping the bound reference via
+ * media_request_object_put()), or false if it was already unbound.
  */
-void media_request_object_unbind(struct media_request_object *obj);
+bool media_request_object_unbind(struct media_request_object *obj);
 
 /**
  * media_request_object_complete - Mark the media request object as complete
@@ -467,8 +491,9 @@ static inline int media_request_object_bind(struct media_request *req,
 	return 0;
 }
 
-static inline void media_request_object_unbind(struct media_request_object *obj)
+static inline bool media_request_object_unbind(struct media_request_object *obj)
 {
+	return false;
 }
 
 static inline void media_request_object_complete(struct media_request_object *obj)
diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
index cec9217d9..859f4068d 100644
--- a/include/media/v4l2-ctrls.h
+++ b/include/media/v4l2-ctrls.h
@@ -10,6 +10,7 @@
 
 #include <linux/list.h>
 #include <linux/mutex.h>
+#include <linux/spinlock.h>
 #include <linux/videodev2.h>
 #include <media/media-request.h>
 
@@ -406,6 +407,10 @@ struct v4l2_ctrl_ref {
  * @requests_queued: List of the queued requests. This determines the order
  *		in which these controls are applied. Once the request is
  *		completed it is removed from this list.
+ * @main_hdl:	Pointer to the parent control handler for request objects;
+ *		NULL for main handlers or once detached.
+ * @requests_lock: Spinlock protecting @requests, @requests_queued,
+ *		@request_is_queued, and @main_hdl.
  * @req_obj:	The &struct media_request_object, used to link into a
  *		&struct media_request. This request object has a refcount.
  */
@@ -423,6 +428,8 @@ struct v4l2_ctrl_handler {
 	bool request_is_queued;
 	struct list_head requests;
 	struct list_head requests_queued;
+	struct v4l2_ctrl_handler *main_hdl;
+	spinlock_t requests_lock;
 	struct media_request_object req_obj;
 };
 


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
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
