Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798199744;
	b=AER4F3H9LP269x7wrff6hXK4uZrii8Eq1/I0XxEu0OYTp+Iqy5LCrtKGbEE8xgD8urA7
	 E9zg9FfmWz2/XmYj4e1DRebbO3SrscVppt1aimqiQslwS7J+O36AGjiJ4hpV27MURKXue
	 rsbVow7lTFhA7NhhCjzChMG8qNM1QyrQ8OkIYb7ldTCdK8/8gRagT54fCrB6RhLV7KqVz
	 +JieSu4xOVBHyEYHRDL5xrGfEaC0o5Oaca7qgyJuOvpx0Kd9/KVTOaiqRlObtZkXkawZ7
	 FyLVJw4tN8oIJCvGL5RNmxCTQyAiOeX7Nmd/kQ98Lofoocq3h6xEGhP93ojNPe0VaKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=1jOWPpb7Qxzw55htsptBBpREkTWd6oF6hZs9MV0HaMg=;
	b=H9kOYiXX2uWmEHva3w+4xMrQtzlBy7a3vyvYekrtMQAq8zJ+Tz3z4jto4ta4ZidhL/5u
	 hQqR5vMcWvRYRgIChNx337kayNwSNVDr3BndjMj6+qi0qiuHVlQHmSUg9iSSBJB4wSyKK
	 W3GexWAgKm1ctE36gBn2azVqfqWLXBzcdJxju88CDp4/Eye5jfPwpRKW2+AAiAeaiJtq3
	 5+m1QANwmmdpwR18bxT9rajV1N4j9vzOTA9ejOHcYeLCbsCcmpfRgWrQMF3+DdfCI+riQ
	 WPGGwuSOuyhAehUjR2rZm3RmCaInQcbe4fklbWFzyAIqg/OoqpFYUJcQeus8P0kh8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAYyly2L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B3984606A6B6
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 11:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAYyly2L
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7225D1F00AEA;
	Fri, 25 Dec 2026 11:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199744;
	bh=1jOWPpb7Qxzw55htsptBBpREkTWd6oF6hZs9MV0HaMg=;
	h=From:To:Cc:Subject:Date;
	b=FAYyly2LhPkJywxqKJwozMPTyUQJE474WFuwKQlmd/iOWhBaiPH1jiMPCfSEGVpp0
	 Y/R7RSYwBglOZGzfRWt8oMgnVYNuorV4smOQaATR/A6eDGigW02I7rCXYwaN/+vxsr
	 8iSskFYVWZMOUdYDbLyu69vjzPaK6Pvv7ZWCodBUAWJy+ZILy7O6VOGUpC61UIlY9s
	 MNaUMVVv46XL54G9LzDm9XLGK9rK1urBT9to5k2p7kmi6sjNOSH1tyZJxFHceg4N37
	 GZFOPxzQORNJR8veqkYSlRZ1GOxcrsjtPSt+JmImEdCDxUESTQvFUwvi4Yru8WYwrg
	 SdPdZx6OHYf4w==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: dvb_frontend: fix fe->dvb use-after-free after unregister
Message-ID: <8268fdf3-a9b6-4b21-8954-b2e76556d2ab@mail.kernel.org>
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
Date: Fri, 25 Dec 2026 11:55:44 +0000 (UTC)

struct dvb_adapter is not reference counted, yet dvb_register_frontend()
stores a raw pointer to it in fe->dvb. Because dvb_unregister_frontend()
returns immediately without waiting for open frontend file descriptors to
close, drivers that embed struct dvb_adapter in their device context can
unregister and free it while userspace still holds an open descriptor. When
that descriptor is later closed, dvb_frontend_release() dereferences the
dangling fe->dvb pointer to lock fe->dvb->mdev_lock (and can also access
fe->dvb->device via dev_dbg() or invoke fe->ops.ts_bus_ctrl() on freed
driver state), triggering a slab-use-after-free in mutex_lock_nested() /
dvb_frontend_release(), or under PREEMPT_RT a spinlock bad magic error
followed by a UBSAN out-of-bounds index in decode_tail(). In addition,
dvb_frontend_do_ioctl() and dvb_frontend_poll() dereference fe->dvb->device
before checking exit state, dvb_frontend_compat_ioctl() does not check
fe->exit, and fe->exit is not reliably set to DVB_FE_DEVICE_REMOVED when no
tuning thread is running.

Add dvb_deactivate_device() to destroy the device node, clear
dvb_minors[dvbdev->minor], and drop the minor table reference under
minor_rwsem, and have dvb_remove_device() reuse it idempotently. Add a
per-frontend release_mutex in struct dvb_frontend_private (initialized in
dvb_register_frontend() and destroyed in __dvb_frontend_free()). In
dvb_unregister_frontend(), deactivate the device first so no
dvb_frontend_open() call can run concurrently or start afterward. Next,
under release_mutex, set fe->exit to DVB_FE_DEVICE_REMOVED with a memory
barrier, wake event waiters, stop the tuning thread, drain in-flight ioctls
via fepriv->sem, disable any active media source under mdev_lock and
graph_mutex if fds remain open (while dvbdev->entity and fe->dvb are still
valid), clear fe->dvb to NULL, and wake fepriv->wait_queue and
dvbdev->wait_queue. Finally, take frontend_mutex to call
dvb_remove_device() and drop the registration reference with
dvb_frontend_put().

Ensure DVB_FE_DEVICE_REMOVED cannot be overwritten by introducing
dvb_frontend_set_exit() using try_cmpxchg() and changing
dvb_frontend_thread() to set DVB_FE_NORMAL_EXIT instead of
DVB_FE_DEVICE_REMOVED when kthread_should_stop() is true. In
dvb_frontend_stop(), drop sema_init(&fepriv->sem, 1) to avoid corrupting
the semaphore while concurrent waiters contend on it, and clear
fepriv->thread and release fepriv->sem if kthread_stop() returns -EINTR.
Update dvb_frontend_get_event() to replace dvb_frontend_test_event() and
wait_woken() with a wait_event_interruptible() loop that also wakes when
fe->exit != DVB_FE_NO_EXIT and returns -ENODEV on exit. Serialize
dvb_generic_release() and final-user cleanup in dvb_frontend_release()
under release_mutex, skipping mdev_lock/disable_source() and
ts_bus_ctrl(fe, 0) once DVB_FE_DEVICE_REMOVED is set while keeping
dvb_frontend_put() outside the lock. Remove the fe->dvb->device debug
prints from dvb_frontend_release() and dvb_frontend_poll(), return EPOLLERR
| EPOLLHUP from dvb_frontend_poll() after removal, move the debug print in
dvb_frontend_do_ioctl() after the fe->exit check, and add the fe->exit
check to dvb_frontend_compat_ioctl(). Use READ_ONCE() when reading fe->exit
across these paths.

fe->ops.ts_bus_ctrl(fe, 0) is intentionally not called from
dvb_unregister_frontend() and is skipped on post-unregister release,
because invoking driver callbacks during disconnect can deadlock on driver
locks or perform invalid hardware accesses on a removed device.

Fixes: fe35637b0a9f ("[media] dvb_frontend: eliminate blocking wait in dvb_unregister_frontend()")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+a4419849944ef2abbfc4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a4419849944ef2abbfc4
Link: https://syzkaller.appspot.com/ai_job?id=d0268079-ea4c-4bbd-8efb-855da4a6b616
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Max Kellermann" <max@duempel.org>
Cc: "Hans Verkuil" <hverkuil+cisco@kernel.org>
Cc: "Ricardo Ribalda" <ribalda@chromium.org>

---
diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f..fa8366d4b 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -31,6 +31,7 @@
 #include <linux/ktime.h>
 #include <linux/compat.h>
 #include <linux/lockdep.h>
+#include <linux/cleanup.h>
 #include <asm/processor.h>
 
 #include <media/dvb_frontend.h>
@@ -97,6 +98,7 @@ struct dvb_frontend_private {
 	struct dvb_frontend_parameters parameters_out;
 	struct dvb_fe_events events;
 	struct semaphore sem;
+	struct mutex release_mutex;
 	struct list_head list_head;
 	wait_queue_head_t wait_queue;
 	struct task_struct *thread;
@@ -141,6 +143,8 @@ static void __dvb_frontend_free(struct dvb_frontend *fe)
 
 	dvb_frontend_invoke_release(fe, fe->ops.release);
 
+	if (fepriv)
+		mutex_destroy(&fepriv->release_mutex);
 	kfree(fepriv);
 }
 
@@ -268,18 +272,6 @@ static void dvb_frontend_add_event(struct dvb_frontend *fe,
 	wake_up_interruptible(&events->wait_queue);
 }
 
-static int dvb_frontend_test_event(struct dvb_frontend_private *fepriv,
-				   struct dvb_fe_events *events)
-{
-	int ret;
-
-	up(&fepriv->sem);
-	ret = events->eventw != events->eventr;
-	down(&fepriv->sem);
-
-	return ret;
-}
-
 static int dvb_frontend_get_event(struct dvb_frontend *fe,
 				  struct dvb_frontend_event *event, int flags)
 {
@@ -294,26 +286,30 @@ static int dvb_frontend_get_event(struct dvb_frontend *fe,
 	}
 
 	if (events->eventw == events->eventr) {
-		struct wait_queue_entry wait;
-		int ret = 0;
+		int ret;
 
 		if (flags & O_NONBLOCK)
 			return -EWOULDBLOCK;
 
-		init_waitqueue_entry(&wait, current);
-		add_wait_queue(&events->wait_queue, &wait);
-		while (!dvb_frontend_test_event(fepriv, events)) {
-			wait_woken(&wait, TASK_INTERRUPTIBLE, 0);
-			if (signal_pending(current)) {
-				ret = -ERESTARTSYS;
-				break;
-			}
+		while (events->eventw == events->eventr) {
+			if (READ_ONCE(fe->exit) != DVB_FE_NO_EXIT)
+				return -ENODEV;
+
+			up(&fepriv->sem);
+			ret = wait_event_interruptible(events->wait_queue,
+						       READ_ONCE(events->eventw) !=
+						       READ_ONCE(events->eventr) ||
+						       READ_ONCE(fe->exit) !=
+						       DVB_FE_NO_EXIT);
+			down(&fepriv->sem);
+			if (ret)
+				return ret;
 		}
-		remove_wait_queue(&events->wait_queue, &wait);
-		if (ret < 0)
-			return ret;
 	}
 
+	if (READ_ONCE(fe->exit) != DVB_FE_NO_EXIT)
+		return -ENODEV;
+
 	mutex_lock(&events->mtx);
 	*event = events->events[events->eventr];
 	events->eventr = (events->eventr + 1) % MAX_EVENT;
@@ -622,11 +618,21 @@ static void dvb_frontend_swzigzag(struct dvb_frontend *fe)
 	}
 }
 
+static void dvb_frontend_set_exit(struct dvb_frontend *fe, unsigned int exit)
+{
+	unsigned int old = READ_ONCE(fe->exit);
+
+	do {
+		if (old == DVB_FE_DEVICE_REMOVED)
+			return;
+	} while (!try_cmpxchg(&fe->exit, &old, exit));
+}
+
 static int dvb_frontend_is_exiting(struct dvb_frontend *fe)
 {
 	struct dvb_frontend_private *fepriv = fe->frontend_priv;
 
-	if (fe->exit != DVB_FE_NO_EXIT)
+	if (READ_ONCE(fe->exit) != DVB_FE_NO_EXIT)
 		return 1;
 
 	if (fepriv->dvbdev->writers == 1)
@@ -689,7 +695,7 @@ static int dvb_frontend_thread(void *data)
 			/* got signal or quitting */
 			if (!down_interruptible(&fepriv->sem))
 				semheld = true;
-			fe->exit = DVB_FE_NORMAL_EXIT;
+			dvb_frontend_set_exit(fe, DVB_FE_NORMAL_EXIT);
 			break;
 		}
 
@@ -796,9 +802,9 @@ static int dvb_frontend_thread(void *data)
 
 	fepriv->thread = NULL;
 	if (kthread_should_stop())
-		fe->exit = DVB_FE_DEVICE_REMOVED;
+		dvb_frontend_set_exit(fe, DVB_FE_NORMAL_EXIT);
 	else
-		fe->exit = DVB_FE_NO_EXIT;
+		dvb_frontend_set_exit(fe, DVB_FE_NO_EXIT);
 	mb();
 
 	if (semheld)
@@ -813,16 +819,17 @@ static void dvb_frontend_stop(struct dvb_frontend *fe)
 
 	dev_dbg(fe->dvb->device, "%s:\n", __func__);
 
-	if (fe->exit != DVB_FE_DEVICE_REMOVED)
-		fe->exit = DVB_FE_NORMAL_EXIT;
+	dvb_frontend_set_exit(fe, DVB_FE_NORMAL_EXIT);
 	mb();
 
 	if (!fepriv->thread)
 		return;
 
-	kthread_stop(fepriv->thread);
+	if (kthread_stop(fepriv->thread) == -EINTR) {
+		fepriv->thread = NULL;
+		up(&fepriv->sem);
+	}
 
-	sema_init(&fepriv->sem, 1);
 	fepriv->state = FESTATE_IDLE;
 
 	/* paranoia check in case a signal arrived */
@@ -2068,15 +2075,16 @@ static int dvb_frontend_do_ioctl(struct file *file, unsigned int cmd,
 	struct dvb_frontend_private *fepriv = fe->frontend_priv;
 	int err;
 
-	dev_dbg(fe->dvb->device, "%s: (%d)\n", __func__, _IOC_NR(cmd));
 	if (down_interruptible(&fepriv->sem))
 		return -ERESTARTSYS;
 
-	if (fe->exit != DVB_FE_NO_EXIT) {
+	if (READ_ONCE(fe->exit) != DVB_FE_NO_EXIT) {
 		up(&fepriv->sem);
 		return -ENODEV;
 	}
 
+	dev_dbg(fe->dvb->device, "%s: (%d)\n", __func__, _IOC_NR(cmd));
+
 	/*
 	 * If the frontend is opened in read-only mode, only the ioctls
 	 * that don't interfere with the tune logic should be accepted.
@@ -2246,6 +2254,11 @@ static long dvb_frontend_compat_ioctl(struct file *file, unsigned int cmd,
 		if (down_interruptible(&fepriv->sem))
 			return -ERESTARTSYS;
 
+		if (READ_ONCE(fe->exit) != DVB_FE_NO_EXIT) {
+			up(&fepriv->sem);
+			return -ENODEV;
+		}
+
 		err = dvb_frontend_handle_compat_ioctl(file, cmd, arg);
 
 		up(&fepriv->sem);
@@ -2751,10 +2764,11 @@ static __poll_t dvb_frontend_poll(struct file *file, struct poll_table_struct *w
 	struct dvb_frontend *fe = dvbdev->priv;
 	struct dvb_frontend_private *fepriv = fe->frontend_priv;
 
-	dev_dbg_ratelimited(fe->dvb->device, "%s:\n", __func__);
-
 	poll_wait(file, &fepriv->events.wait_queue, wait);
 
+	if (READ_ONCE(fe->exit) == DVB_FE_DEVICE_REMOVED)
+		return EPOLLERR | EPOLLHUP;
+
 	if (fepriv->events.eventw != fepriv->events.eventr)
 		return (EPOLLIN | EPOLLRDNORM | EPOLLPRI);
 
@@ -2927,31 +2941,33 @@ static int dvb_frontend_release(struct inode *inode, struct file *file)
 	struct dvb_frontend_private *fepriv = fe->frontend_priv;
 	int ret;
 
-	dev_dbg(fe->dvb->device, "%s:\n", __func__);
-
 	if ((file->f_flags & O_ACCMODE) != O_RDONLY) {
 		fepriv->release_jiffies = jiffies;
 		mb();
 	}
 
-	ret = dvb_generic_release(inode, file);
+	scoped_guard(mutex, &fepriv->release_mutex) {
+		ret = dvb_generic_release(inode, file);
 
-	if (dvbdev->users == -1) {
-		wake_up(&fepriv->wait_queue);
+		if (dvbdev->users == -1) {
+			wake_up(&fepriv->wait_queue);
+			if (READ_ONCE(fe->exit) != DVB_FE_DEVICE_REMOVED) {
 #ifdef CONFIG_MEDIA_CONTROLLER_DVB
-		mutex_lock(&fe->dvb->mdev_lock);
-		if (fe->dvb->mdev) {
-			mutex_lock(&fe->dvb->mdev->graph_mutex);
-			if (fe->dvb->mdev->disable_source)
-				fe->dvb->mdev->disable_source(dvbdev->entity);
-			mutex_unlock(&fe->dvb->mdev->graph_mutex);
-		}
-		mutex_unlock(&fe->dvb->mdev_lock);
+				mutex_lock(&fe->dvb->mdev_lock);
+				if (fe->dvb->mdev) {
+					mutex_lock(&fe->dvb->mdev->graph_mutex);
+					if (fe->dvb->mdev->disable_source)
+						fe->dvb->mdev->disable_source(dvbdev->entity);
+					mutex_unlock(&fe->dvb->mdev->graph_mutex);
+				}
+				mutex_unlock(&fe->dvb->mdev_lock);
 #endif
-		if (fe->exit != DVB_FE_NO_EXIT)
-			wake_up(&dvbdev->wait_queue);
-		if (fe->ops.ts_bus_ctrl)
-			fe->ops.ts_bus_ctrl(fe, 0);
+				if (fe->ops.ts_bus_ctrl)
+					fe->ops.ts_bus_ctrl(fe, 0);
+			}
+			if (READ_ONCE(fe->exit) != DVB_FE_NO_EXIT)
+				wake_up(&dvbdev->wait_queue);
+		}
 	}
 
 	dvb_frontend_put(fe);
@@ -3061,6 +3077,7 @@ int dvb_register_frontend(struct dvb_adapter *dvb,
 	dvb_frontend_get(fe);
 
 	sema_init(&fepriv->sem, 1);
+	mutex_init(&fepriv->release_mutex);
 	init_waitqueue_head(&fepriv->wait_queue);
 	init_waitqueue_head(&fepriv->events.wait_queue);
 	mutex_init(&fepriv->events.mtx);
@@ -3095,13 +3112,67 @@ EXPORT_SYMBOL(dvb_register_frontend);
 int dvb_unregister_frontend(struct dvb_frontend *fe)
 {
 	struct dvb_frontend_private *fepriv = fe->frontend_priv;
+	struct dvb_device *dvbdev = fepriv->dvbdev;
 
 	dev_dbg(fe->dvb->device, "%s:\n", __func__);
 
-	mutex_lock(&frontend_mutex);
-	dvb_frontend_stop(fe);
-	dvb_remove_device(fepriv->dvbdev);
+	/*
+	 * Phase 1: Unpublish and deactivate the minor so no dvb_frontend_open()
+	 * can be in flight or enter afterwards.
+	 */
+	dvb_deactivate_device(dvbdev);
+
+	/*
+	 * Phase 2: Serialize with dvb_frontend_release(), mark the frontend
+	 * permanently removed, wake event waiters, stop the tuning thread, and
+	 * drain in-flight ioctls.
+	 */
+	scoped_guard(mutex, &fepriv->release_mutex) {
+		WRITE_ONCE(fe->exit, DVB_FE_DEVICE_REMOVED);
+		/*
+		 * Ensure fe->exit is visible before waking event waiters and
+		 * proceeding with teardown; pairs with the waitqueue ordering
+		 * before READ_ONCE(fe->exit) in dvb_frontend_get_event() and
+		 * dvb_frontend_poll().
+		 */
+		mb();
+		wake_up_interruptible(&fepriv->events.wait_queue);
+
+		dvb_frontend_stop(fe);
 
+		/* Drain any in-flight ioctls before tearing down resources. */
+		down(&fepriv->sem);
+		up(&fepriv->sem);
+
+		/*
+		 * Phase 3: While dvbdev->entity and fe->dvb are still alive,
+		 * tear down active media state if fds remain open, then detach
+		 * the un-refcounted adapter pointer.
+		 */
+#ifdef CONFIG_MEDIA_CONTROLLER_DVB
+		if (dvbdev->users != -1) {
+			mutex_lock(&fe->dvb->mdev_lock);
+			if (fe->dvb->mdev) {
+				mutex_lock(&fe->dvb->mdev->graph_mutex);
+				if (fe->dvb->mdev->disable_source)
+					fe->dvb->mdev->disable_source(dvbdev->entity);
+				mutex_unlock(&fe->dvb->mdev->graph_mutex);
+			}
+			mutex_unlock(&fe->dvb->mdev_lock);
+		}
+#endif
+		fe->dvb = NULL;
+
+		wake_up(&fepriv->wait_queue);
+		wake_up(&dvbdev->wait_queue);
+	}
+
+	/*
+	 * Phase 4: Remove media entities and device list entry, then drop the
+	 * registration reference.
+	 */
+	mutex_lock(&frontend_mutex);
+	dvb_remove_device(dvbdev);
 	/* fe is invalid now */
 	mutex_unlock(&frontend_mutex);
 	dvb_frontend_put(fe);
diff --git a/drivers/media/dvb-core/dvbdev.c b/drivers/media/dvb-core/dvbdev.c
index d753d3295..f1ee2b4e0 100644
--- a/drivers/media/dvb-core/dvbdev.c
+++ b/drivers/media/dvb-core/dvbdev.c
@@ -591,19 +591,28 @@ int dvb_register_device(struct dvb_adapter *adap, struct dvb_device **pdvbdev,
 }
 EXPORT_SYMBOL(dvb_register_device);
 
-void dvb_remove_device(struct dvb_device *dvbdev)
+void dvb_deactivate_device(struct dvb_device *dvbdev)
 {
 	if (!dvbdev)
 		return;
 
 	down_write(&minor_rwsem);
-	dvb_minors[dvbdev->minor] = NULL;
-	dvb_device_put(dvbdev);
+	if (dvb_minors[dvbdev->minor] == dvbdev) {
+		device_destroy(dvb_class, MKDEV(DVB_MAJOR, dvbdev->minor));
+		dvb_minors[dvbdev->minor] = NULL;
+		dvb_device_put(dvbdev);
+	}
 	up_write(&minor_rwsem);
+}
 
-	dvb_media_device_free(dvbdev);
+void dvb_remove_device(struct dvb_device *dvbdev)
+{
+	if (!dvbdev)
+		return;
 
-	device_destroy(dvb_class, MKDEV(DVB_MAJOR, dvbdev->minor));
+	dvb_deactivate_device(dvbdev);
+
+	dvb_media_device_free(dvbdev);
 
 	list_del(&dvbdev->list_head);
 }
diff --git a/include/media/dvbdev.h b/include/media/dvbdev.h
index e5a00d126..37dc6cd63 100644
--- a/include/media/dvbdev.h
+++ b/include/media/dvbdev.h
@@ -263,6 +263,18 @@ int dvb_register_device(struct dvb_adapter *adap,
 			enum dvb_device_type type,
 			int demux_sink_pads);
 
+/**
+ * dvb_deactivate_device - Unpublish and deactivate a registered DVB device
+ *
+ * @dvbdev:	pointer to struct dvb_device
+ *
+ * Destroys the device node, removes @dvbdev from the minor table under
+ * minor_rwsem to drain in-flight opens and block future opens, and drops the
+ * minor table reference. Idempotent when called more than once for the same
+ * @dvbdev.
+ */
+void dvb_deactivate_device(struct dvb_device *dvbdev);
+
 /**
  * dvb_remove_device - Remove a registered DVB device
  *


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
