Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169218;
	b=3QuOKBiANNUue7KOQwTsK404z3tVyorh00v/wDFjKUCMJm6toOxtdjLNalzMXZkZVfYt
	 /hTVS1l1yer9/2k+ezvBMQdqBImZJJa0iCqgeMVSS3dfnHLMHUu+/lqbkIg+guDm2CRgb
	 IX8JQ77655+pTgs0MT0VO9wdWd2mIqABF++kLTTgRS05uNJ14PTwM7rlk+NfKPOAvdeYC
	 t10FGEDse78H+ZBzfXChbm9WeEoNh6EMjjke+cv9sNwuG4zAoSRsFIqf+9WMIaNZgJopH
	 Zpg2QZcuv571pfx49Qd7a5ONr4tZ5PDe+M5yhGWjmpxIREVafX+cU1NyyBbyzAOs4aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=nfRFY7zuJS8mPdanXMm2zc6mIPYWATQeJwdUMtLOPDY=;
	b=FNQQbYzu406+G8AlB0IDJ0Ic2j2nXnDu5RvKDtzX3TzfwP/e5ZJSrAojqMIJ9BtBqdq3
	 zhjN6picmWihEhjLSfg//wR7UQkUpiuOC8oT8azVniO/9EqUfy4RXnxe9Q1H3wzocO4Kw
	 5qj/vq/jh6ionWizDPPDaLFDiqHRPtq0LwrqX6LLOvz+SnbaWjXk0028xJlPeNXCpGjtn
	 0xvziNJUKV52PfJhTgu2uvL0vzF0muQJikaeK346l8XGro9LPBw7po1vzHZxbqnTxigP1
	 fM8TiR2NuS3CnEYFbKmv5QYYSHJUaPlrJ1V9otAHGuKKhwF840SMZbvt+COpNsSbS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5xMWMIC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2D198606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 03:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5xMWMIC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8B9381F000DA;
	Fri, 25 Dec 2026 03:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798169217;
	bh=nfRFY7zuJS8mPdanXMm2zc6mIPYWATQeJwdUMtLOPDY=;
	h=From:To:Cc:Subject:Date;
	b=O5xMWMIC0AAFT5/oU44mE0+5dztT3qzsYKOWHy9679UKBdC+yR7CpfTNYg4lFAK+f
	 UDtAHvIEqNPuEgQaDr4Yp8kVNCllCk+7BAO2Yoh7cci2jcgnpF1dxnoB/O6MxVXMT0
	 ndnWzL6zlKJHiWkIsxgesgeCyD7kfkYeyreOYJDZuv1+gf1JxZ2sgg5rboSiLXU+Wg
	 ngAui4v1LlgFxbePGeZSmqrWAUPy7QpsizdJbgI44XOHx3ykx0cvbx9cTuQlHpsNUI
	 bgha/nWk1dhltD/u8pMIxFmSFUTjl2ifwGVLKZdXpdVa60C3yQt1sWLTqG+gfRXDS/
	 lOvASugabNMcg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] HID: roccat: avoid sleeping locks in roccat_report_event()
Message-ID: <2009bfd0-b980-49c2-8715-792fb60ddde3@mail.kernel.org>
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
Date: Fri, 25 Dec 2026 03:26:57 +0000 (UTC)

roccat_report_event() acquires two sleeping mutexes, device->readers_lock
and device->cbuf_lock, even though it is called from HID .raw_event
callbacks executing in atomic or interrupt-disabled softirq context during
USB URB completion (for example via hid_ctrl() -> __hid_input_report() ->
savu_raw_event() -> savu_report_to_chrdev() -> roccat_report_event()). This
triggers "BUG: sleeping function called from invalid context at
kernel/locking/mutex.c:623", lockdep's "[ BUG: Invalid wait context ]", and
"do not call blocking ops when !TASK_RUNNING" when the completion interrupt
hits a sleeping task. Commit cacdb14b1c8d introduced the cbuf_lock mutex
acquisition and commit d802d848308b added the readers_lock mutex
acquisition in roccat_report_event().

Replace device->readers_lock and device->cbuf_lock with a single IRQ-safe
spinlock (spinlock_t cbuf_lock) protecting both the readers list and the
circular buffer, and convert struct roccat_report into a kref-refcounted
object with a flexible value[] payload stored by pointer in device->cbuf.
In roccat_report_event(), allocate reports with kmalloc_flex(...,
GFP_ATOMIC), update the ring buffer slot and advance any overflowing
reader->cbuf_start under spinlock_irqsave, and drop the evicted report
reference and call wake_up_interruptible() after releasing the lock. In
roccat_read(), wait with wait_event_interruptible(), dequeue the next
unread report and acquire a kref while advancing reader->cbuf_start under
cbuf_lock via roccat_fetch_report(), perform copy_to_user() outside all
locks, and release the reference afterward with kref_put(). Update
roccat_poll() to check data availability with roccat_data_available(),
roccat_connect() to initialize cbuf_lock as a spinlock, and
roccat_free_device() to release non-NULL buffer entries via kref_put().

In roccat_open(), move the sleeping hid_hw_power() and hid_hw_open() calls
outside the reader-list lock since device->open is already serialized by
devices_lock, and take cbuf_lock with spinlock_irqsave only to initialize
reader->cbuf_start and add the reader to device->readers; do the same
around list_del() in roccat_release(). Lock ordering is strictly
devices_lock -> cbuf_lock, and using IRQ-saving spinlock helpers keeps
roccat_report_event() safe from both interrupt/softirq .raw_event callbacks
and process-context sysfs callers without changing any exported interfaces.

Fixes: cacdb14b1c8d ("HID: roccat: Fix use-after-free in roccat_read()")
Fixes: d802d848308b ("HID: roccat: fix use-after-free in
roccat_report_event")

Fixes: cacdb14b1c8d ("HID: roccat: Fix use-after-free in roccat_read()")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+5b108620e38fdba6dfcb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5b108620e38fdba6dfcb
Link: https://syzkaller.appspot.com/ai_job?id=8d304a79-a235-4624-bef8-8cc5001a36fd
To: "Benjamin Tissoires" <bentiss@kernel.org>
To: "Stefan Achatz" <erazor_de@users.sourceforge.net>
To: "Jiri Kosina" <jikos@kernel.org>
To: <linux-input@vger.kernel.org>
To: "Hyunwoo Kim" <imv4bel@gmail.com>

---
diff --git a/drivers/hid/hid-roccat.c b/drivers/hid/hid-roccat.c
index 4ed8822fe..daaac0c49 100644
--- a/drivers/hid/hid-roccat.c
+++ b/drivers/hid/hid-roccat.c
@@ -21,8 +21,12 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/cdev.h>
+#include <linux/cleanup.h>
+#include <linux/kref.h>
 #include <linux/poll.h>
 #include <linux/sched/signal.h>
+#include <linux/spinlock.h>
+#include <linux/wait.h>
 #include <linux/hid-roccat.h>
 #include <linux/module.h>
 
@@ -33,7 +37,8 @@
 #define ROCCAT_CBUF_SIZE 16
 
 struct roccat_report {
-	uint8_t *value;
+	struct kref ref;
+	uint8_t value[];
 };
 
 struct roccat_device {
@@ -46,16 +51,15 @@ struct roccat_device {
 	struct device *dev;
 	struct hid_device *hid;
 	struct list_head readers;
-	/* protects modifications of readers list */
-	struct mutex readers_lock;
 
 	/*
 	 * circular_buffer has one writer and multiple readers with their own
 	 * read pointers
 	 */
-	struct roccat_report cbuf[ROCCAT_CBUF_SIZE];
+	struct roccat_report *cbuf[ROCCAT_CBUF_SIZE];
 	int cbuf_end;
-	struct mutex cbuf_lock;
+	/* protects readers list and circular buffer */
+	spinlock_t cbuf_lock;
 };
 
 struct roccat_reader {
@@ -76,6 +80,13 @@ static bool roccat_device_available(struct roccat_device *device)
 	return atomic_read(&device->exist);
 }
 
+static void roccat_free_report(struct kref *ref)
+{
+	struct roccat_report *report = container_of(ref, struct roccat_report, ref);
+
+	kfree(report);
+}
+
 static void roccat_free_device(struct kref *ref)
 {
 	struct roccat_device *device;
@@ -84,94 +95,87 @@ static void roccat_free_device(struct kref *ref)
 	WARN_ON(!mutex_is_locked(&devices_lock));
 
 	device = container_of(ref, struct roccat_device, ref);
-	for (i = 0; i < ROCCAT_CBUF_SIZE; i++)
-		kfree(device->cbuf[i].value);
+	for (i = 0; i < ROCCAT_CBUF_SIZE; i++) {
+		if (device->cbuf[i])
+			kref_put(&device->cbuf[i]->ref, roccat_free_report);
+	}
 
 	devices[device->minor] = NULL;
-	mutex_destroy(&device->readers_lock);
-	mutex_destroy(&device->cbuf_lock);
 	kfree(device);
 }
 
+static bool roccat_data_available(struct roccat_reader *reader)
+{
+	struct roccat_device *device = reader->device;
+
+	guard(spinlock_irqsave)(&device->cbuf_lock);
+	return reader->cbuf_start != device->cbuf_end;
+}
+
+static struct roccat_report *roccat_fetch_report(struct roccat_reader *reader)
+{
+	struct roccat_device *device = reader->device;
+	struct roccat_report *report = NULL;
+
+	guard(spinlock_irqsave)(&device->cbuf_lock);
+	if (reader->cbuf_start != device->cbuf_end) {
+		report = device->cbuf[reader->cbuf_start];
+		kref_get(&report->ref);
+		reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
+	}
+	return report;
+}
+
 static ssize_t roccat_read(struct file *file, char __user *buffer,
 		size_t count, loff_t *ppos)
 {
 	struct roccat_reader *reader = file->private_data;
 	struct roccat_device *device = reader->device;
 	struct roccat_report *report;
-	ssize_t retval = 0, len;
-	DECLARE_WAITQUEUE(wait, current);
-
-	mutex_lock(&device->cbuf_lock);
-
-	/* no data? */
-	if (reader->cbuf_start == device->cbuf_end) {
-		add_wait_queue(&device->wait, &wait);
-		set_current_state(TASK_INTERRUPTIBLE);
-
-		/* wait for data */
-		while (reader->cbuf_start == device->cbuf_end) {
-			if (file->f_flags & O_NONBLOCK) {
-				retval = -EAGAIN;
-				break;
-			}
-			if (signal_pending(current)) {
-				retval = -ERESTARTSYS;
-				break;
-			}
-			if (!roccat_device_available(device)) {
-				retval = -EIO;
-				break;
-			}
-
-			mutex_unlock(&device->cbuf_lock);
-			schedule();
-			mutex_lock(&device->cbuf_lock);
-			set_current_state(TASK_INTERRUPTIBLE);
-		}
+	ssize_t retval, len;
 
-		set_current_state(TASK_RUNNING);
-		remove_wait_queue(&device->wait, &wait);
-	}
+	for (;;) {
+		report = roccat_fetch_report(reader);
+		if (report)
+			break;
+
+		if (file->f_flags & O_NONBLOCK)
+			return -EAGAIN;
 
-	/* here we either have data or a reason to return if retval is set */
-	if (retval)
-		goto exit_unlock;
+		if (!roccat_device_available(device))
+			return -EIO;
+
+		retval = wait_event_interruptible(device->wait,
+				roccat_data_available(reader) ||
+				!roccat_device_available(device));
+		if (retval)
+			return retval;
+	}
 
-	report = &device->cbuf[reader->cbuf_start];
 	/*
 	 * If report is larger than requested amount of data, rest of report
 	 * is lost!
 	 */
-	len = device->report_size > count ? count : device->report_size;
-
-	if (copy_to_user(buffer, report->value, len)) {
+	len = min_t(size_t, device->report_size, count);
+	if (copy_to_user(buffer, report->value, len))
 		retval = -EFAULT;
-		goto exit_unlock;
-	}
-	retval += len;
-	reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
+	else
+		retval = len;
 
-exit_unlock:
-	mutex_unlock(&device->cbuf_lock);
+	kref_put(&report->ref, roccat_free_report);
 	return retval;
 }
 
 static __poll_t roccat_poll(struct file *file, poll_table *wait)
 {
 	struct roccat_reader *reader = file->private_data;
-	bool avail;
 
 	poll_wait(file, &reader->device->wait, wait);
 
 	if (!roccat_device_available(reader->device))
 		return EPOLLERR | EPOLLHUP;
 
-	mutex_lock(&reader->device->cbuf_lock);
-	avail = (reader->cbuf_start != reader->device->cbuf_end);
-	mutex_unlock(&reader->device->cbuf_lock);
-
-	return avail ? EPOLLIN | EPOLLRDNORM : 0;
+	return roccat_data_available(reader) ? EPOLLIN | EPOLLRDNORM : 0;
 }
 
 static int roccat_open(struct inode *inode, struct file *file)
@@ -195,34 +199,31 @@ static int roccat_open(struct inode *inode, struct file *file)
 		goto exit_err_devices;
 	}
 
-	mutex_lock(&device->readers_lock);
-
 	if (!device->open++) {
 		/* power on device on adding first reader */
 		error = hid_hw_power(device->hid, PM_HINT_FULLON);
 		if (error < 0) {
 			--device->open;
-			goto exit_err_readers;
+			goto exit_err_devices;
 		}
 
 		error = hid_hw_open(device->hid);
 		if (error < 0) {
 			hid_hw_power(device->hid, PM_HINT_NORMAL);
 			--device->open;
-			goto exit_err_readers;
+			goto exit_err_devices;
 		}
 		kref_get(&device->ref);
 	}
 
 	reader->device = device;
-	/* new reader doesn't get old events */
-	reader->cbuf_start = device->cbuf_end;
-
-	list_add_tail(&reader->node, &device->readers);
+	scoped_guard(spinlock_irqsave, &device->cbuf_lock) {
+		/* new reader doesn't get old events */
+		reader->cbuf_start = device->cbuf_end;
+		list_add_tail(&reader->node, &device->readers);
+	}
 	file->private_data = reader;
 
-exit_err_readers:
-	mutex_unlock(&device->readers_lock);
 exit_err_devices:
 	mutex_unlock(&devices_lock);
 	if (error)
@@ -238,9 +239,8 @@ static int roccat_release(struct inode *inode, struct file *file)
 	if (WARN_ON(!device))
 		return -ENODEV;
 
-	mutex_lock(&device->readers_lock);
-	list_del(&reader->node);
-	mutex_unlock(&device->readers_lock);
+	scoped_guard(spinlock_irqsave, &device->cbuf_lock)
+		list_del(&reader->node);
 	kfree(reader);
 
 	mutex_lock(&devices_lock);
@@ -272,39 +272,36 @@ int roccat_report_event(int minor, u8 const *data)
 {
 	struct roccat_device *device;
 	struct roccat_reader *reader;
-	struct roccat_report *report;
-	uint8_t *new_value;
+	struct roccat_report *report, *old_report;
 
 	device = devices[minor];
 
-	new_value = kmemdup(data, device->report_size, GFP_ATOMIC);
-	if (!new_value)
+	report = kmalloc_flex(*report, value, device->report_size, GFP_ATOMIC);
+	if (!report)
 		return -ENOMEM;
 
-	mutex_lock(&device->readers_lock);
-	mutex_lock(&device->cbuf_lock);
-
-	report = &device->cbuf[device->cbuf_end];
-
-	/* passing NULL is safe */
-	kfree(report->value);
-
-	report->value = new_value;
-	device->cbuf_end = (device->cbuf_end + 1) % ROCCAT_CBUF_SIZE;
-
-	list_for_each_entry(reader, &device->readers, node) {
-		/*
-		 * As we already inserted one element, the buffer can't be
-		 * empty. If start and end are equal, buffer is full and we
-		 * increase start, so that slow reader misses one event, but
-		 * gets the newer ones in the right order.
-		 */
-		if (reader->cbuf_start == device->cbuf_end)
-			reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
+	kref_init(&report->ref);
+	memcpy(report->value, data, device->report_size);
+
+	scoped_guard(spinlock_irqsave, &device->cbuf_lock) {
+		old_report = device->cbuf[device->cbuf_end];
+		device->cbuf[device->cbuf_end] = report;
+		device->cbuf_end = (device->cbuf_end + 1) % ROCCAT_CBUF_SIZE;
+
+		list_for_each_entry(reader, &device->readers, node) {
+			/*
+			 * As we already inserted one element, the buffer can't be
+			 * empty. If start and end are equal, buffer is full and we
+			 * increase start, so that slow reader misses one event, but
+			 * gets the newer ones in the right order.
+			 */
+			if (reader->cbuf_start == device->cbuf_end)
+				reader->cbuf_start = (reader->cbuf_start + 1) % ROCCAT_CBUF_SIZE;
+		}
 	}
 
-	mutex_unlock(&device->cbuf_lock);
-	mutex_unlock(&device->readers_lock);
+	if (old_report)
+		kref_put(&old_report->ref, roccat_free_report);
 
 	wake_up_interruptible(&device->wait);
 	return 0;
@@ -361,8 +358,7 @@ int roccat_connect(const struct class *klass, struct hid_device *hid, int report
 
 	init_waitqueue_head(&device->wait);
 	INIT_LIST_HEAD(&device->readers);
-	mutex_init(&device->readers_lock);
-	mutex_init(&device->cbuf_lock);
+	spin_lock_init(&device->cbuf_lock);
 	kref_init(&device->ref);
 	device->minor = minor;
 	device->hid = hid;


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
