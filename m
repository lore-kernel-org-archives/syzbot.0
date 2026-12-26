Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328354;
	b=FPw9BQNAr9cMBuYSwwOeZJ5lRlombpzPsScfbO6BILpYTCuUJeA6BFGWKPbAaz2apqEH
	 ebirKqX3mTG/rvggIbHykt0n7LF5+fPQ0EPgwrNU/epMqjpG0Vi4ckEIOFZ3hc5D4pIvG
	 oSXmVvDw2AWMXTb7/i47pA33ew3rTTfssBTrHOH/n+vdABamUhaQI/UbRszG8ZTk6i/Tz
	 EdWIdUiMJk3WPW1VdJ4UGQ4EqO+j4BTPw182ut2kX1i41QZtDRTgdbT+EgzhWhWSc0Mlx
	 OYUwVW/hAYwQ0jciAalXZgp+YfgaD+8IQwHUUoVxQ3ddlfiVS4xFGQnrA1CrzixQNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=TsJMWw3kcgiLMTW9vFRZKVjmXsc3saVdTUMAD2zEBmU=;
	b=1Q0Okrlke5RMYUZnxJo+XN8OMmCpu8AIypnTiXkuHouOmu/Y4zs6XKkR1tz/rRpyfZ2H
	 Uy+vy6qpu1XdYt5MWZE7oxt24o1zJvbV0zPUIaKzVjMfKf6UDZQUhUbh1WayqaRuejnFs
	 V7CtU/1UKsLsynrru54eSzm4W7pjY84/M3QUXsBomy7zQHLUillkx61iO/LuWt4ZBVzIE
	 +5dZSVq2ct3TFH4030n46T46Oycx6GrvIEjuH+NmAd8Q4Am7kE3AREOiIvtbdWGr68r6I
	 MivMORr7xYAZ+1BMTXyasVyQHWzM54H5Eh7joTrvSy/ZL39fE8BrP5c6WIm+PIoIY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDLZ+33p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CF9F5606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 23:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDLZ+33p
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4D91F1F000DA;
	Sat, 26 Dec 2026 23:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798328354;
	bh=TsJMWw3kcgiLMTW9vFRZKVjmXsc3saVdTUMAD2zEBmU=;
	h=From:To:Cc:Subject:Date;
	b=hDLZ+33pgfP4HVlVAa1sW2JvoBemPI1VQYFtLXFRhOBMhWGd3InDWbk/z1HJ3c65k
	 RoHCUJOIV2cZzyZFFOUX4qhmMbqP/LOPnohiQcchbJJphOBOASz6DpLmeDm7NnUDGL
	 Em7XK99rZZ8Yo4pMDxT7QdfmqGW2EGCq7lAcMSAeCr0iEVcOFDmlCSGCXMH0FnJ4o6
	 CdOB7tU0VKchzGKLrR+AGUljIetlJOVj/1/xmeppmUpWEQ3DRIW57bi4m7bTBUv9XH
	 U/QAzjj/glQxZHYRv3GBV9bh9R2qUkfmSRdMjxlpJW2/vDJQHlLshvyikAhl2dikG8
	 HQVTM7YTenqMg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: mc, v4l2: fix request object unbind and teardown race
Message-ID: <c3f310d7-23ca-45f4-b27d-eb48fb331ecb@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 23:39:14 +0000 (UTC)

A cloned V4L2 request control handler (struct v4l2_ctrl_handler) is linked
simultaneously on both req->objects and main_hdl->requests with a single
bound reference on req_obj and no reference pinning either req or main_hdl.
When closing a media request file descriptor races with freeing the parent
control handler (for example, closing a V4L2 video file descriptor),
media_request_release() -> media_request_clean() and
v4l2_ctrl_handler_free() -> v4l2_ctrl_handler_free_request() can
concurrently iterate their respective lists without locking and invoke
media_request_object_unbind() on the same object. Because
media_request_object_unbind() reads obj->req without req->lock and
unconditionally calls list_del(&obj->list) after acquiring req->lock, the
losing thread triggers a list_del corruption BUG at lib/list_debug.c:58
(LIST_POISON1) or a KASAN slab-use-after-free in
__list_del_entry_valid_or_report() after the winning thread unbinds and
frees the object. The same race also allows accessing a freed req or a
destroyed main_hdl during an in-flight unbind callback.

Make request object unbinding atomic with single-owner reference release.
Add media_request_get_unless_zero() and change
media_request_object_unbind() to return true only when it actually unbound
the object (with matching !CONFIG_MEDIA_CONTROLLER stubs). Factor the
locked unlink and state accounting into __media_request_object_unbind()
using list_del_init() and WRITE_ONCE(obj->req, NULL), pairing with
READ_ONCE()/WRITE_ONCE() on obj->req in media_request_object_bind(),
media_request_object_release(), and media_request_object_unbind(). Re-check
obj->req == req under req->lock in media_request_object_unbind(), returning
false if another thread already unbound the object. Transition req->state
to MEDIA_REQUEST_STATE_CLEANING under req->lock in media_request_release(),
and drain req->objects one entry at a time under req->lock in
media_request_clean(), dropping the lock only around obj->ops->unbind() and
media_request_object_put(). Update vb2_buffer_done(), __vb2_buf_cancel(),
and vb2_core_dqbuf() to drop the bound object reference only when
media_request_object_unbind() returns true (preserving the WARN_ON(1) in
vb2_core_dqbuf()).

Coordinate control handler binding and teardown under hdl->lock so neither
req nor main_hdl can be freed while in use. Hold from->lock across both
media_request_object_bind() and list_add_tail(&hdl->requests,
&from->requests) in v4l2_ctrl_request_bind() so cloned handlers never
appear on req->objects before being tracked on from->requests; this keeps
lock ordering consistent with v4l2_ctrl_request_unbind(), which acquires
main_hdl->lock only after req->lock is released. In
v4l2_ctrl_handler_free_request(), drop the unlocked list_empty() fast path
and scan hdl->requests under hdl->lock, pinning each entry whose request is
still alive with media_request_get_unless_zero() and
media_request_object_get() before unlocking to unbind. Put the bound object
reference only if media_request_object_unbind() returned true, then drop
the temporary object and request references with req last. If entries
remain on hdl->requests that cannot be pinned because media_request_clean()
is already unbinding them, wait with wait_var_event_mutex() until
hdl->requests becomes empty, woken by wake_up_var_locked() in
v4l2_ctrl_request_unbind(), so no in-flight unbind callback touches
main_hdl after v4l2_ctrl_handler_free_request() returns.

Fixes: 6fa6f831f095 ("media: v4l2-ctrls: add core request support")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+3d85a6002fec563bdfe7@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3d85a6002fec563bdfe7
Link: https://syzkaller.appspot.com/ai_job?id=30be72b6-6892-4ba4-a61f-482459577cf3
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
index bc432b8dd..ee1f740ed 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1255,10 +1255,9 @@ void vb2_buffer_done(struct vb2_buffer *vb, enum vb2_buffer_state state)
 	}
 	atomic_dec(&q->owned_by_drv_count);
 
-	if (state != VB2_BUF_STATE_QUEUED && vb->req_obj.req) {
-		media_request_object_unbind(&vb->req_obj);
+	if (state != VB2_BUF_STATE_QUEUED &&
+	    media_request_object_unbind(&vb->req_obj))
 		media_request_object_put(&vb->req_obj);
-	}
 
 	spin_unlock_irqrestore(&q->done_lock, flags);
 
@@ -1810,10 +1809,8 @@ static void __vb2_buf_cancel(struct vb2_buffer *vb)
 	}
 	__vb2_dqbuf(vb);
 
-	if (vb->req_obj.req) {
-		media_request_object_unbind(&vb->req_obj);
+	if (media_request_object_unbind(&vb->req_obj))
 		media_request_object_put(&vb->req_obj);
-	}
 	if (vb->request)
 		media_request_put(vb->request);
 	vb->request = NULL;
@@ -2272,8 +2269,8 @@ int vb2_core_dqbuf(struct vb2_queue *q, unsigned int *pindex, void *pb,
 	/* go back to dequeued state */
 	__vb2_dqbuf(vb);
 
-	if (WARN_ON(vb->req_obj.req)) {
-		media_request_object_unbind(&vb->req_obj);
+	if (media_request_object_unbind(&vb->req_obj)) {
+		WARN_ON(1);
 		media_request_object_put(&vb->req_obj);
 	}
 	if (vb->request)
diff --git a/drivers/media/mc/mc-request.c b/drivers/media/mc/mc-request.c
index e1387f039..8f2bd1f45 100644
--- a/drivers/media/mc/mc-request.c
+++ b/drivers/media/mc/mc-request.c
@@ -36,18 +36,62 @@ media_request_state_str(enum media_request_state state)
 	return request_state[state];
 }
 
+static bool __media_request_object_unbind(struct media_request *req,
+					  struct media_request_object *obj)
+{
+	lockdep_assert_held(&req->lock);
+
+	list_del_init(&obj->list);
+	WRITE_ONCE(obj->req, NULL);
+
+	if (req->state == MEDIA_REQUEST_STATE_COMPLETE)
+		return false;
+
+	if (WARN_ON(req->state == MEDIA_REQUEST_STATE_VALIDATING))
+		return false;
+
+	if (req->state == MEDIA_REQUEST_STATE_CLEANING) {
+		if (!obj->completed)
+			req->num_incomplete_objects--;
+		return false;
+	}
+
+	if (WARN_ON(!req->num_incomplete_objects))
+		return false;
+
+	req->num_incomplete_objects--;
+	if (req->state == MEDIA_REQUEST_STATE_QUEUED &&
+	    !req->num_incomplete_objects && !req->manual_completion) {
+		req->state = MEDIA_REQUEST_STATE_COMPLETE;
+		wake_up_interruptible_all(&req->poll_wait);
+		return true;
+	}
+
+	return false;
+}
+
 static void media_request_clean(struct media_request *req)
 {
-	struct media_request_object *obj, *obj_safe;
+	struct media_request_object *obj;
+	unsigned long flags;
 
+	spin_lock_irqsave(&req->lock, flags);
 	/* Just a sanity check. No other code path is allowed to change this. */
 	WARN_ON(req->state != MEDIA_REQUEST_STATE_CLEANING);
 	WARN_ON(req->updating_count);
 	WARN_ON(req->access_count);
 
-	list_for_each_entry_safe(obj, obj_safe, &req->objects, list) {
-		media_request_object_unbind(obj);
+	while ((obj = list_first_entry_or_null(&req->objects,
+					       struct media_request_object,
+					       list))) {
+		__media_request_object_unbind(req, obj);
+		spin_unlock_irqrestore(&req->lock, flags);
+
+		if (obj->ops->unbind)
+			obj->ops->unbind(obj);
 		media_request_object_put(obj);
+
+		spin_lock_irqsave(&req->lock, flags);
 	}
 
 	req->updating_count = 0;
@@ -55,6 +99,8 @@ static void media_request_clean(struct media_request *req)
 	WARN_ON(req->num_incomplete_objects);
 	req->num_incomplete_objects = 0;
 	req->manual_completion = false;
+	spin_unlock_irqrestore(&req->lock, flags);
+
 	wake_up_interruptible_all(&req->poll_wait);
 }
 
@@ -63,11 +109,13 @@ static void media_request_release(struct kref *kref)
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
 
@@ -345,7 +393,7 @@ static void media_request_object_release(struct kref *kref)
 {
 	struct media_request_object *obj =
 		container_of(kref, struct media_request_object, kref);
-	struct media_request *req = obj->req;
+	struct media_request *req = READ_ONCE(obj->req);
 	struct media_device *mdev = obj->mdev;
 
 	if (WARN_ON(req))
@@ -413,7 +461,7 @@ int media_request_object_bind(struct media_request *req,
 		    req->state != MEDIA_REQUEST_STATE_QUEUED))
 		goto unlock;
 
-	obj->req = req;
+	WRITE_ONCE(obj->req, req);
 	obj->ops = ops;
 	obj->priv = priv;
 	obj->mdev = req->mdev;
@@ -432,48 +480,30 @@ int media_request_object_bind(struct media_request *req,
 }
 EXPORT_SYMBOL_GPL(media_request_object_bind);
 
-void media_request_object_unbind(struct media_request_object *obj)
+bool media_request_object_unbind(struct media_request_object *obj)
 {
-	struct media_request *req = obj->req;
+	struct media_request *req = READ_ONCE(obj->req);
 	unsigned long flags;
-	bool completed = false;
+	bool completed;
 
-	if (WARN_ON(!req))
-		return;
+	if (!req)
+		return false;
 
 	spin_lock_irqsave(&req->lock, flags);
-	list_del(&obj->list);
-	obj->req = NULL;
-
-	if (req->state == MEDIA_REQUEST_STATE_COMPLETE)
-		goto unlock;
-
-	if (WARN_ON(req->state == MEDIA_REQUEST_STATE_VALIDATING))
-		goto unlock;
-
-	if (req->state == MEDIA_REQUEST_STATE_CLEANING) {
-		if (!obj->completed)
-			req->num_incomplete_objects--;
-		goto unlock;
-	}
-
-	if (WARN_ON(!req->num_incomplete_objects))
-		goto unlock;
-
-	req->num_incomplete_objects--;
-	if (req->state == MEDIA_REQUEST_STATE_QUEUED &&
-	    !req->num_incomplete_objects && !req->manual_completion) {
-		req->state = MEDIA_REQUEST_STATE_COMPLETE;
-		completed = true;
-		wake_up_interruptible_all(&req->poll_wait);
+	if (obj->req != req) {
+		spin_unlock_irqrestore(&req->lock, flags);
+		return false;
 	}
 
-unlock:
+	completed = __media_request_object_unbind(req, obj);
 	spin_unlock_irqrestore(&req->lock, flags);
+
 	if (obj->ops->unbind)
 		obj->ops->unbind(obj);
 	if (completed)
 		media_request_put(req);
+
+	return true;
 }
 EXPORT_SYMBOL_GPL(media_request_object_unbind);
 
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-request.c b/drivers/media/v4l2-core/v4l2-ctrls-request.c
index 5c2fc767c..7242603b6 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-request.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-request.c
@@ -9,6 +9,7 @@
 
 #include <linux/export.h>
 #include <linux/slab.h>
+#include <linux/wait_bit.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-dev.h>
 #include <media/v4l2-ioctl.h>
@@ -27,16 +28,11 @@ void v4l2_ctrl_handler_init_request(struct v4l2_ctrl_handler *hdl)
 /* Free the request-related fields in a control handler */
 void v4l2_ctrl_handler_free_request(struct v4l2_ctrl_handler *hdl)
 {
-	struct v4l2_ctrl_handler *req, *next_req;
-
 	/*
-	 * Do nothing if this isn't the main handler or the main
-	 * handler is not used in any request.
-	 *
-	 * The main handler can be identified by having a NULL ops pointer in
-	 * the request object.
+	 * Do nothing if this isn't the main handler. The main handler can be
+	 * identified by having a NULL ops pointer in the request object.
 	 */
-	if (hdl->req_obj.ops || list_empty(&hdl->requests))
+	if (hdl->req_obj.ops)
 		return;
 
 	/*
@@ -44,10 +40,46 @@ void v4l2_ctrl_handler_free_request(struct v4l2_ctrl_handler *hdl)
 	 * outstanding requests, then unbind and put those objects before
 	 * freeing the main handler.
 	 */
-	list_for_each_entry_safe(req, next_req, &hdl->requests, requests) {
-		media_request_object_unbind(&req->req_obj);
-		media_request_object_put(&req->req_obj);
+	mutex_lock(hdl->lock);
+	for (;;) {
+		struct v4l2_ctrl_handler *req_hdl;
+		struct media_request_object *obj = NULL;
+		struct media_request *req = NULL;
+
+		list_for_each_entry(req_hdl, &hdl->requests, requests) {
+			req = READ_ONCE(req_hdl->req_obj.req);
+			if (req && media_request_get_unless_zero(req)) {
+				obj = &req_hdl->req_obj;
+				media_request_object_get(obj);
+				break;
+			}
+		}
+
+		if (!obj) {
+			if (list_empty(&hdl->requests))
+				break;
+			/*
+			 * Any remaining request objects on hdl->requests are
+			 * already being unbound by media_request_clean(). Wait
+			 * for their v4l2_ctrl_request_unbind() callbacks to
+			 * finish under hdl->lock before destroying hdl.
+			 */
+			wait_var_event_mutex(&hdl->requests,
+					     list_empty(&hdl->requests),
+					     hdl->lock);
+			break;
+		}
+
+		mutex_unlock(hdl->lock);
+
+		if (media_request_object_unbind(obj))
+			media_request_object_put(obj);
+		media_request_object_put(obj);
+		media_request_put(req);
+
+		mutex_lock(hdl->lock);
 	}
+	mutex_unlock(hdl->lock);
 }
 
 static int v4l2_ctrl_request_clone(struct v4l2_ctrl_handler *hdl,
@@ -104,6 +136,8 @@ static void v4l2_ctrl_request_unbind(struct media_request_object *obj)
 		list_del_init(&hdl->requests_queued);
 		hdl->request_is_queued = false;
 	}
+	if (list_empty(&main_hdl->requests))
+		wake_up_var_locked(&main_hdl->requests, main_hdl->lock);
 	mutex_unlock(main_hdl->lock);
 }
 
@@ -156,13 +190,12 @@ static int v4l2_ctrl_request_bind(struct media_request *req,
 	ret = v4l2_ctrl_request_clone(hdl, from);
 
 	if (!ret) {
+		mutex_lock(from->lock);
 		ret = media_request_object_bind(req, &req_ops,
 						from, false, &hdl->req_obj);
-		if (!ret) {
-			mutex_lock(from->lock);
+		if (!ret)
 			list_add_tail(&hdl->requests, &from->requests);
-			mutex_unlock(from->lock);
-		}
+		mutex_unlock(from->lock);
 	}
 	return ret;
 }
diff --git a/include/media/media-request.h b/include/media/media-request.h
index 43ed18c11..6b0ef25ea 100644
--- a/include/media/media-request.h
+++ b/include/media/media-request.h
@@ -12,6 +12,7 @@
 #ifndef MEDIA_REQUEST_H
 #define MEDIA_REQUEST_H
 
+#include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -183,6 +184,20 @@ static inline void media_request_get(struct media_request *req)
 	kref_get(&req->kref);
 }
 
+/**
+ * media_request_get_unless_zero - Get the media request if refcount is non-zero
+ *
+ * @req: The media request
+ *
+ * Return: true if a reference was acquired, false if the request is already
+ * being released.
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
@@ -260,6 +275,12 @@ static inline void media_request_get(struct media_request *req)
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
@@ -402,8 +423,11 @@ int media_request_object_bind(struct media_request *req,
  * @obj: The object
  *
  * Unbind the media request object from the request.
+ *
+ * Return: true if the object was bound and unbound by this call, false if it
+ * was already unbound.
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
