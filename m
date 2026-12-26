Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307084;
	b=A8eCLJoetL5oGeKmvv6Zg6wuaEtx7wbMhWH+HYCjAcx8y94b7usb/ny8/flr1pAWs/gV
	 qdAdK7ohyjjCwro600iz2wOJtEpF0DFGMee3ePQ0TVdOp8nG0gDhCktXugZUbkSFnnWe6
	 usQPEL1Dtn4RKk29GcoCTkFxsLpcGBGlTzETIywG80uPWx1afi8Zhna3D876zKxLPand7
	 SrOq7hX0ITCASUaiwySGPd+hqYVkwE61f72NwmsdIxMzLJPgQXDzaU7qi9akkNl35Z6/U
	 naolJ+U2su8WUJuGXdGpMo4rWPsu58x2B6Zz7Im3lC+Zy71I1wF6CdtvFqSQfSt2aVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=17fq45fq0dyVCeafWc+nJHwbdgnic4/lA7qPdu+3uTE=;
	b=mmLpellnQFISTobDSIiHUCJNebfeR15/BCu7rIdwcGFcvDaEswWbDPxjsz7sVnfWKSOJ
	 ayPMQwUHmDgFMnxvsoU5wOFVauBo+Kxf5EhcTMer1JdJSo0rPHUe+maFeZiupBvLlPKpm
	 ngyv1RiErX9EPXpi1WXnRqomipVYjdyRIiPLfjIe4az537NotOlVaficBUry+fXLTb7p9
	 i4j3kQceZO9MXpNgR9DKukHvDSaYxos6yl3QvhG3DHOEpwoTzoSb97uDbJ47/VPDOonri
	 MAAoOzI02X7cN3ivBl+oUepdR8hjo+JCDSlxxSS2R/jvxT3nvvqI88MOSAWNLmAN8oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IG9Hr9oP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DB0FE606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 17:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IG9Hr9oP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9F3DC1F000D9;
	Sat, 26 Dec 2026 17:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798307084;
	bh=17fq45fq0dyVCeafWc+nJHwbdgnic4/lA7qPdu+3uTE=;
	h=From:To:Cc:Subject:Date;
	b=IG9Hr9oPpmJdeIK8gYwyiroVaiaWhNUIufh+IwvQYjBVMFAcgm4elNBWsEgxU0LLB
	 JYnTBEyePKul51uPLig3XsSJ3r8g7D2FqalmN9Y09W+j189UeyqMdKIYQXH21ZcKpz
	 JoBMg4AsPZGkpH4hD0bbT6wwnx7VWWnXiCtBb/IOtD8Bq0+K+2y9HxooWmMJdMON4p
	 uoHE6+Mfe22BzV0zmPn71N+c9nuc7mDmM5dzyjIa8DtyrwLXqFpQ0bgpSSGbLkj7Mc
	 N5mWSxSMg1ZRT9Itcgp6WrDgwvZ3jYjNQPSBcly1qw8BITN9EQejtMfZ2MbesdK+yJ
	 soMnMYJg+4nBQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] Input: sur40 - tie state lifetime to v4l2_device release
Message-ID: <0912b374-3214-4dbd-9794-a09011391382@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 17:44:44 +0000 (UTC)

struct sur40_state embeds struct v4l2_device and struct video_device, and
sur40_video_device sets .release to video_device_release_empty while
leaving sur40->v4l2.release unset. Because video_unregister_device() does
not wait for open file descriptors to close, calling
v4l2_ctrl_handler_free(), kfree(sur40->bulk_in_buffer), and kfree(sur40)
synchronously in sur40_disconnect() frees the state while userspace still
holds a reference to the video device. A subsequent V4L2 operation on the
open descriptor triggers a slab use-after-free, such as in v4l2_ioctl()
when reading vdev->fops. The post-video_register_device() error path in
sur40_probe() has the same lifetime bug if input_register_device() fails
after the video node is exposed.

Defer teardown to a new sur40_v4l2_release() callback registered on
sur40->v4l2.release, freeing the control handler, unregistering the
v4l2_device, and freeing sur40->bulk_in_buffer and sur40 only once both the
driver and the last open V4L2 file descriptor drop their references. In
sur40_disconnect() and the err_unreg_video path of sur40_probe() (after
freeing the unregistered input device), replace video_unregister_device()
and synchronous frees with vb2_video_unregister_device(),
v4l2_device_disconnect(), and v4l2_device_put(). Guard the err_unreg_video
path to return directly instead of falling through to the pre-registration
cleanup ladder, and reuse err_free_ctrl for the sur40->hdl.error path.

Use vb2_video_unregister_device() so that the queue lock (sur40->lock) is
acquired after clearing V4L2_FL_REGISTERED and the videobuf2 queue is
released immediately on disconnect. Because v4l2_read() and v4l2_poll()
check video_is_registered() before taking sur40->lock, also reject
!video_is_registered(&sur40->vdev) with -ENODEV in sur40_queue_setup() to
prevent buffer allocation after disconnect.

Since vb2_video_unregister_device() invokes sur40_stop_streaming() during
disconnect after input_unregister_device() has stopped sur40_poll(), fix
sur40_stop_streaming() to set sur40->sequence to -1 and call
return_all_buffers() before vb2_wait_for_all_buffers() to avoid hanging
indefinitely on queued buffers. Protect accesses to sur40->sequence with
sur40->qlock in sur40_start_streaming(), sur40_stop_streaming(), and
sur40_process_video(), and jump to err_poll in sur40_process_video() when
streaming has stopped so the in-flight buffer is always completed via
vb2_buffer_done().

Fixes: e831cd251fb9 ("[media] add raw video stream support for Samsung SUR40")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+8a2d4c239f6a86fa9c63@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8a2d4c239f6a86fa9c63
Link: https://syzkaller.appspot.com/ai_job?id=55a2f4a3-5e9f-47fd-80ef-20361c4270bf
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
To: <linux-input@vger.kernel.org>
To: "Florian Echtler" <floe@butterbrot.org>
Cc: "Oliver" <oliverburns.kernel@gmail.com>

---
diff --git a/drivers/input/touchscreen/sur40.c b/drivers/input/touchscreen/sur40.c
index 09d8c5f8d..f29703b34 100644
--- a/drivers/input/touchscreen/sur40.c
+++ b/drivers/input/touchscreen/sur40.c
@@ -532,7 +532,7 @@ static void sur40_process_video(struct sur40_state *sur40)
 	struct sur40_buffer *new_buf;
 	struct usb_sg_request sgr;
 	struct sg_table *sgt;
-	int result, bulk_read;
+	int result, bulk_read, seq;
 
 	if (!vb2_start_streaming_called(&sur40->queue))
 		return;
@@ -598,12 +598,17 @@ static void sur40_process_video(struct sur40_state *sur40)
 	dev_dbg(sur40->dev, "image acquired\n");
 
 	/* return error if streaming was stopped in the meantime */
-	if (sur40->sequence == -1)
-		return;
+	scoped_guard(spinlock, &sur40->qlock) {
+		seq = sur40->sequence;
+		if (seq != -1)
+			sur40->sequence++;
+	}
+	if (seq == -1)
+		goto err_poll;
 
 	/* mark as finished */
 	new_buf->vb.vb2_buf.timestamp = ktime_get_ns();
-	new_buf->vb.sequence = sur40->sequence++;
+	new_buf->vb.sequence = seq;
 	new_buf->vb.field = V4L2_FIELD_NONE;
 	vb2_buffer_done(&new_buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
 	dev_dbg(sur40->dev, "buffer marked done\n");
@@ -647,6 +652,17 @@ static int sur40_input_setup_events(struct input_dev *input_dev)
 	return 0;
 }
 
+static void sur40_v4l2_release(struct v4l2_device *v4l2_dev)
+{
+	struct sur40_state *sur40 =
+		container_of(v4l2_dev, struct sur40_state, v4l2);
+
+	v4l2_ctrl_handler_free(&sur40->hdl);
+	v4l2_device_unregister(&sur40->v4l2);
+	kfree(sur40->bulk_in_buffer);
+	kfree(sur40);
+}
+
 /* Check candidate USB interface. */
 static int sur40_probe(struct usb_interface *interface,
 		       const struct usb_device_id *id)
@@ -727,6 +743,7 @@ static int sur40_probe(struct usb_interface *interface,
 
 	/* register the video master device */
 	snprintf(sur40->v4l2.name, sizeof(sur40->v4l2.name), "%s", DRIVER_LONG);
+	sur40->v4l2.release = sur40_v4l2_release;
 	error = v4l2_device_register(sur40->dev, &sur40->v4l2);
 	if (error) {
 		dev_err(&interface->dev,
@@ -778,9 +795,8 @@ static int sur40_probe(struct usb_interface *interface,
 	if (sur40->hdl.error) {
 		dev_err(&interface->dev,
 			"Unable to register video controls.");
-		v4l2_ctrl_handler_free(&sur40->hdl);
 		error = sur40->hdl.error;
-		goto err_unreg_v4l2;
+		goto err_free_ctrl;
 	}
 
 	error = video_register_device(&sur40->vdev, VFL_TYPE_TOUCH, -1);
@@ -805,7 +821,12 @@ static int sur40_probe(struct usb_interface *interface,
 	return 0;
 
 err_unreg_video:
-	video_unregister_device(&sur40->vdev);
+	input_free_device(input);
+	vb2_video_unregister_device(&sur40->vdev);
+	v4l2_device_disconnect(&sur40->v4l2);
+	v4l2_device_put(&sur40->v4l2);
+	return error;
+
 err_free_ctrl:
 	v4l2_ctrl_handler_free(&sur40->hdl);
 err_unreg_v4l2:
@@ -827,12 +848,9 @@ static void sur40_disconnect(struct usb_interface *interface)
 
 	input_unregister_device(sur40->input);
 
-	v4l2_ctrl_handler_free(&sur40->hdl);
-	video_unregister_device(&sur40->vdev);
-	v4l2_device_unregister(&sur40->v4l2);
-
-	kfree(sur40->bulk_in_buffer);
-	kfree(sur40);
+	vb2_video_unregister_device(&sur40->vdev);
+	v4l2_device_disconnect(&sur40->v4l2);
+	v4l2_device_put(&sur40->v4l2);
 
 	usb_set_intfdata(interface, NULL);
 	dev_dbg(&interface->dev, "%s is now disconnected\n", DRIVER_DESC);
@@ -852,6 +870,9 @@ static int sur40_queue_setup(struct vb2_queue *q,
 	struct sur40_state *sur40 = vb2_get_drv_priv(q);
 	unsigned int q_num_bufs = vb2_get_num_buffers(q);
 
+	if (!video_is_registered(&sur40->vdev))
+		return -ENODEV;
+
 	if (q_num_bufs + *nbuffers < 3)
 		*nbuffers = 3 - q_num_bufs;
 
@@ -918,7 +939,9 @@ static int sur40_start_streaming(struct vb2_queue *vq, unsigned int count)
 {
 	struct sur40_state *sur40 = vb2_get_drv_priv(vq);
 
-	sur40->sequence = 0;
+	scoped_guard(spinlock, &sur40->qlock)
+		sur40->sequence = 0;
+
 	return 0;
 }
 
@@ -929,11 +952,14 @@ static int sur40_start_streaming(struct vb2_queue *vq, unsigned int count)
 static void sur40_stop_streaming(struct vb2_queue *vq)
 {
 	struct sur40_state *sur40 = vb2_get_drv_priv(vq);
-	vb2_wait_for_all_buffers(vq);
-	sur40->sequence = -1;
+
+	scoped_guard(spinlock, &sur40->qlock)
+		sur40->sequence = -1;
 
 	/* Release all active buffers */
 	return_all_buffers(sur40, VB2_BUF_STATE_ERROR);
+
+	vb2_wait_for_all_buffers(vq);
 }
 
 /* V4L ioctl */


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
