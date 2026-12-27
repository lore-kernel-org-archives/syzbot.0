Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341285;
	b=EOt6cncYaU9MeqsUrZyfUVsIBQy0+B1ynFuOBzoA7vE/WFvGll3gJYeWa3Sw+w9p+mtw
	 0ZCVnAMPO2dLkUwuu0rHq6Ke/IppIGICOGnqQtWr1FFtf6ko4FQJdEMJlgZHdORp9R3Nk
	 /CV/jkSw3yyOvPnKuBxZ/qZplYOgp0Eenec26t7Mrha5zFhAG03i6dUnGroXTSsmwzfU+
	 gVnWlqd0Tqmb/JqqTsKA5FaE5B2qdlORKX3TPsudv184zFR8+CSyIHIR21+CfwySCjbwA
	 kmXdyRhA5Pwl2Bt3Qcx8UdP901qraYVTSGNsbYMMk92WZmyyQj7aJqCnINnwjML6mAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=3AJ5cJ3958pP1bcvQ1cgXc4vyY63QqHKpAiiD+LFt0k=;
	b=wYqVflxXPyYUU/oTqPbabDikYy9tHKUZ7wwDCzUejGQEExC4cZLMo2jHT5EHB06dq/pZ
	 j4xwFfQ82+QN4+LvGKkpLqVXnMn2JlKdK9zIpCRGwYPhyZKzSomuYSivLWXJvndKL7ckt
	 yq6Z80AiGO5GgXBUyeA3BhvHdatCe101mwIC5NMImL12MNCVVpX2HUvQomDtX6y+mQWe0
	 kmbONfF0W1+mmPi0J2nYuUVC02ycg/eYyFCB+yfy4qPjEZ0+OT3BpaNqiux4UdWdA7n5p
	 gKIizVOUFywW7jBQtsBeTobzdnCP3VfS3+1vRjRSYDd5ZCGb2dsMmVswM7Fqn82C40w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klFSeASB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 82A50606A31A
	for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 03:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klFSeASB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DCF831F000D9;
	Sun, 27 Dec 2026 03:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798341285;
	bh=3AJ5cJ3958pP1bcvQ1cgXc4vyY63QqHKpAiiD+LFt0k=;
	h=From:To:Cc:Subject:Date;
	b=klFSeASBxzCewFJoCrFjBZP7/crDyssvVafdEakSNMh2vwR+GIYQ1aQjE8XbAvx8s
	 Oa9X6zYyk9DoybogEZu4zY/sN5TD/FWsOSbYvMyTUC/aTKe4O3cj8zaC8NLVPqV8zM
	 4j8fsiyKiVKTgWTKuruyQ1Y5MMWEY37T1zqNoOl+F2UzNx4QqHEcvTKq5/xvvsR5wm
	 yxyoXvA8ugUzMsEUHheGV6Y6XwtqvLEHjEuxCk5Vlrr+iwduRDWN0rhort75lh4IPm
	 AEvT9DmqHmsHNuKW7xf6PEEo7ob5v6mxBLQSOObP60nRkQmt4JhjH8OmzhlOgxCXUz
	 dxZSqtWezYDSw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] USB: serial: kobil_sct: fix submitting active interrupt-out URB
Message-ID: <93f47100-892a-4cc2-ba5f-8c10e26dbf08@mail.kernel.org>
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
Date: Sun, 27 Dec 2026 03:14:44 +0000 (UTC)

kobil_write() submits the single pre-allocated port->interrupt_out_urb
without tracking whether it is still in flight or holding a lock, and
kobil_write_int_callback() is empty. It also sleeps with msleep(24) between
chunks of a multi-packet APDU and calls usb_kill_urb() on
port->interrupt_in_urb for half-duplex devices, violating the non-sleeping,
potentially concurrent tty_operations::write contract. If a previous write
URB has not completed before the next write() call or loop iteration,
kobil_write() modifies the active transfer buffer and calls
usb_submit_urb() on an already active URB, triggering a warning ("URB ...
submitted while active") in usb_submit_urb() and returning -EBUSY, which is
ignored. In addition, a zero wMaxPacketSize on the interrupt-out endpoint
causes kobil_write() to loop forever attempting to submit zero-length
chunks.

Convert the driver to spinlock-protected, callback-driven asynchronous
transfers. Add a spinlock and is_open, reading, and writing flags to struct
kobil_private, require an interrupt-in endpoint via .num_interrupt_in = 1,
and reject ports with a zero interrupt_out_size in kobil_port_probe() with
-EINVAL. Serialize URB state transitions and usb_submit_urb(...,
GFP_ATOMIC) calls under priv->lock, while dropping the lock before
usb_unlink_urb(), usb_kill_urb(), tty_flip_buffer_push(), and
usb_serial_port_softint().

Remove the blocking loop, msleep(24), and usb_kill_urb() from
kobil_write(). Return 0 immediately when the port is closed or a write is
already in progress, clamp copied data to the remaining buffer space, and
on half-duplex adapters (Adapter B and Adapter K) asynchronously unlink an
active interrupt-in URB instead of submitting the write immediately. Drive
subsequent chunks from kobil_write_int_callback(), hand off from
kobil_read_int_callback() once an unlinked read completes, restart reading
on half-duplex devices when a write finishes or fails (unless shutting
down), and call usb_serial_port_softint() to wake writers when a write
completes or aborts.

Also return negative write submission errors from kobil_write() instead of
ignoring them, update kobil_write_room() to report 0 while closed or
writing and the remaining buffer space otherwise, and implement
kobil_chars_in_buffer() to report only bytes belonging to an active write
so idle partial APDUs do not stall closing. Reset and tear down state
safely across kobil_open() and kobil_close() by clearing is_open and
writing before killing both URBs.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2f8a2038faa905b92ff6
Link: https://syzkaller.appspot.com/ai_job?id=f7ae2045-3a5c-4ba3-94ae-4d76d5a5f9c5
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: "Johan Hovold" <johan@kernel.org>
To: <linux-usb@vger.kernel.org>
To: "Linus Torvalds" <torvalds@ppc970.osdl.org>

---
diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sct.c
index 4a622cf8e..5d180f0f1 100644
--- a/drivers/usb/serial/kobil_sct.c
+++ b/drivers/usb/serial/kobil_sct.c
@@ -52,6 +52,7 @@ static void kobil_close(struct usb_serial_port *port);
 static int  kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 			 const unsigned char *buf, int count);
 static unsigned int kobil_write_room(struct tty_struct *tty);
+static unsigned int kobil_chars_in_buffer(struct tty_struct *tty);
 static int  kobil_ioctl(struct tty_struct *tty,
 			unsigned int cmd, unsigned long arg);
 static int  kobil_tiocmget(struct tty_struct *tty);
@@ -80,6 +81,7 @@ static struct usb_serial_driver kobil_device = {
 	.description =		"KOBIL USB smart card terminal",
 	.id_table =		id_table,
 	.num_ports =		1,
+	.num_interrupt_in =	1,
 	.num_interrupt_out =	1,
 	.port_probe =		kobil_port_probe,
 	.port_remove =		kobil_port_remove,
@@ -92,6 +94,7 @@ static struct usb_serial_driver kobil_device = {
 	.close =		kobil_close,
 	.write =		kobil_write,
 	.write_room =		kobil_write_room,
+	.chars_in_buffer =	kobil_chars_in_buffer,
 	.read_int_callback =	kobil_read_int_callback,
 	.write_int_callback =	kobil_write_int_callback,
 };
@@ -101,12 +104,77 @@ static struct usb_serial_driver * const serial_drivers[] = {
 };
 
 struct kobil_private {
+	spinlock_t lock;
 	unsigned char buf[KOBIL_BUF_LENGTH]; /* buffer for the APDU to send */
-	int filled;  /* index of the last char in buf */
-	int cur_pos; /* index of the next char to send in buf */
+	int filled;  /* number of buffered bytes in buf */
+	int cur_pos; /* number of completed bytes in buf */
+	bool is_open;
+	bool reading;
+	bool writing;
 	__u16 device_type;
 };
 
+static bool kobil_is_half_duplex(const struct kobil_private *priv)
+{
+	return priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
+	       priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID;
+}
+
+static bool kobil_apdu_complete(const struct kobil_private *priv)
+{
+	/* TWIN, KAAN SIM and adapter K use the same protocol. */
+	if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID)
+		return priv->filled > 3 && priv->filled >= priv->buf[2] + 4;
+
+	return priv->filled > 2 && priv->filled >= priv->buf[1] + 3;
+}
+
+static int kobil_submit_read_urb(struct usb_serial_port *port)
+{
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+	int result;
+
+	lockdep_assert_held(&priv->lock);
+
+	if (!priv->is_open || priv->reading)
+		return 0;
+
+	result = usb_submit_urb(port->interrupt_in_urb, GFP_ATOMIC);
+	if (!result)
+		priv->reading = true;
+	else if (result != -EPERM && result != -ENODEV)
+		dev_err(&port->dev, "%s - failed submitting read urb: %d\n",
+			__func__, result);
+
+	return result;
+}
+
+static int kobil_submit_write_urb(struct usb_serial_port *port)
+{
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+	int todo, length, result;
+
+	lockdep_assert_held(&priv->lock);
+
+	todo = priv->filled - priv->cur_pos;
+	length = min(todo, port->interrupt_out_size);
+	memcpy(port->interrupt_out_buffer, priv->buf + priv->cur_pos, length);
+	port->interrupt_out_urb->transfer_buffer_length = length;
+
+	result = usb_submit_urb(port->interrupt_out_urb, GFP_ATOMIC);
+	if (result) {
+		if (result != -EPERM && result != -ENODEV)
+			dev_err(&port->dev,
+				"%s - failed submitting write urb: %d\n",
+				__func__, result);
+		priv->writing = false;
+		priv->filled = 0;
+		priv->cur_pos = 0;
+	}
+
+	return result;
+}
+
 static int kobil_ctrl_send(struct usb_serial_port *port, u8 req, u16 val)
 {
 	return usb_control_msg(port->serial->dev,
@@ -128,12 +196,14 @@ static int kobil_port_probe(struct usb_serial_port *port)
 	struct usb_serial *serial = port->serial;
 	struct kobil_private *priv;
 
-	priv = kmalloc_obj(struct kobil_private);
+	if (!port->interrupt_out_size)
+		return -EINVAL;
+
+	priv = kzalloc_obj(*priv);
 	if (!priv)
 		return -ENOMEM;
 
-	priv->filled = 0;
-	priv->cur_pos = 0;
+	spin_lock_init(&priv->lock);
 	priv->device_type = le16_to_cpu(serial->dev->descriptor.idProduct);
 
 	switch (priv->device_type) {
@@ -217,128 +287,221 @@ static int kobil_open(struct tty_struct *tty, struct usb_serial_port *port)
 		result = kobil_ctrl_send(port, SUSBCRequest_Misc, SUSBCR_MSC_ResetAllQueues);
 		dev_dbg(dev, "%s - Send reset_all_queues URB returns: %i\n", __func__, result);
 	}
-	if (priv->device_type == KOBIL_USBTWIN_PRODUCT_ID ||
-			priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-			priv->device_type == KOBIL_KAAN_SIM_PRODUCT_ID) {
+	kfree(transfer_buffer);
+
+	spin_lock_irq(&priv->lock);
+	priv->filled = 0;
+	priv->cur_pos = 0;
+	priv->writing = false;
+	priv->reading = false;
+	priv->is_open = true;
+	if (priv->device_type != KOBIL_ADAPTER_K_PRODUCT_ID) {
 		/* start reading (Adapter B 'cause PNP string) */
-		result = usb_submit_urb(port->interrupt_in_urb, GFP_KERNEL);
+		result = kobil_submit_read_urb(port);
 		dev_dbg(dev, "%s - Send read URB returns: %i\n", __func__, result);
 	}
+	spin_unlock_irq(&priv->lock);
 
-	kfree(transfer_buffer);
 	return 0;
 }
 
 
 static void kobil_close(struct usb_serial_port *port)
 {
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+
 	/* FIXME: Add rts/dtr methods */
+	spin_lock_irq(&priv->lock);
+	priv->is_open = false;
+	priv->writing = false;
+	priv->filled = 0;
+	priv->cur_pos = 0;
+	spin_unlock_irq(&priv->lock);
+
 	usb_kill_urb(port->interrupt_out_urb);
 	usb_kill_urb(port->interrupt_in_urb);
+
+	spin_lock_irq(&priv->lock);
+	priv->reading = false;
+	spin_unlock_irq(&priv->lock);
 }
 
 
 static void kobil_read_int_callback(struct urb *urb)
 {
-	int result;
 	struct usb_serial_port *port = urb->context;
+	struct kobil_private *priv = usb_get_serial_port_data(port);
 	unsigned char *data = urb->transfer_buffer;
 	int status = urb->status;
+	unsigned long flags;
+	bool wakeup = false;
+	int result;
 
 	if (status) {
 		dev_dbg(&port->dev, "%s - Read int status not zero: %d\n", __func__, status);
-		return;
-	}
-
-	if (urb->actual_length) {
+	} else if (urb->actual_length) {
 		usb_serial_debug_data(&port->dev, __func__, urb->actual_length,
-									data);
+				      data);
 		tty_insert_flip_string(&port->port, data, urb->actual_length);
 		tty_flip_buffer_push(&port->port);
 	}
 
-	result = usb_submit_urb(port->interrupt_in_urb, GFP_ATOMIC);
-	dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
+	spin_lock_irqsave(&priv->lock, flags);
+	priv->reading = false;
+	if (!priv->is_open) {
+		spin_unlock_irqrestore(&priv->lock, flags);
+		return;
+	}
+
+	if (kobil_is_half_duplex(priv) && priv->writing) {
+		if (status == -ENOENT || status == -ESHUTDOWN) {
+			priv->writing = false;
+			priv->filled = 0;
+			priv->cur_pos = 0;
+			wakeup = true;
+		} else {
+			result = kobil_submit_write_urb(port);
+			if (result) {
+				wakeup = true;
+				if (!status || status == -ECONNRESET)
+					kobil_submit_read_urb(port);
+			}
+		}
+	} else if (!status || status == -ECONNRESET) {
+		result = kobil_submit_read_urb(port);
+		dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
+	}
+	spin_unlock_irqrestore(&priv->lock, flags);
+
+	if (wakeup)
+		usb_serial_port_softint(port);
 }
 
 
 static void kobil_write_int_callback(struct urb *urb)
 {
+	struct usb_serial_port *port = urb->context;
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+	int status = urb->status;
+	unsigned long flags;
+	int result;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	if (!priv->is_open || !priv->writing) {
+		spin_unlock_irqrestore(&priv->lock, flags);
+		return;
+	}
+
+	if (status) {
+		dev_dbg(&port->dev, "%s - write int status: %d\n", __func__, status);
+		priv->writing = false;
+		priv->filled = 0;
+		priv->cur_pos = 0;
+		if (kobil_is_half_duplex(priv) &&
+		    status != -ENOENT && status != -ESHUTDOWN)
+			kobil_submit_read_urb(port);
+		spin_unlock_irqrestore(&priv->lock, flags);
+		usb_serial_port_softint(port);
+		return;
+	}
+
+	priv->cur_pos += urb->transfer_buffer_length;
+	if (priv->cur_pos < priv->filled) {
+		result = kobil_submit_write_urb(port);
+		if (!result) {
+			spin_unlock_irqrestore(&priv->lock, flags);
+			return;
+		}
+	} else {
+		priv->writing = false;
+		priv->filled = 0;
+		priv->cur_pos = 0;
+	}
+
+	if (kobil_is_half_duplex(priv))
+		kobil_submit_read_urb(port);
+
+	spin_unlock_irqrestore(&priv->lock, flags);
+	usb_serial_port_softint(port);
 }
 
 
 static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 			const unsigned char *buf, int count)
 {
-	struct kobil_private *priv;
-	int length, todo, result;
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+	unsigned long flags;
+	bool unlink_read = false;
+	int result = 0;
 
 	if (count == 0) {
 		dev_dbg(&port->dev, "%s - write request of 0 bytes\n", __func__);
 		return 0;
 	}
 
-	priv = usb_get_serial_port_data(port);
-
-	if (count > (KOBIL_BUF_LENGTH - priv->filled)) {
-		dev_dbg(&port->dev, "%s - Error: write request bigger than buffer size\n", __func__);
-		return -ENOMEM;
+	spin_lock_irqsave(&priv->lock, flags);
+	if (!priv->is_open || priv->writing) {
+		spin_unlock_irqrestore(&priv->lock, flags);
+		return 0;
 	}
 
+	count = min(count, KOBIL_BUF_LENGTH - priv->filled);
+
 	/* Copy data to buffer */
 	memcpy(priv->buf + priv->filled, buf, count);
 	usb_serial_debug_data(&port->dev, __func__, count, priv->buf + priv->filled);
-	priv->filled = priv->filled + count;
-
-	/* only send complete block. TWIN, KAAN SIM and adapter K
-	   use the same protocol. */
-	if (((priv->device_type != KOBIL_ADAPTER_B_PRODUCT_ID) && (priv->filled > 2) && (priv->filled >= (priv->buf[1] + 3))) ||
-	     ((priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID) && (priv->filled > 3) && (priv->filled >= (priv->buf[2] + 4)))) {
-		/* stop reading (except TWIN and KAAN SIM) */
-		if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-				priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
-			usb_kill_urb(port->interrupt_in_urb);
-		}
-
-		todo = priv->filled - priv->cur_pos;
+	priv->filled += count;
 
-		while (todo > 0) {
-			/* max 8 byte in one urb (endpoint size) */
-			length = min(todo, port->interrupt_out_size);
-			/* copy data to transfer buffer */
-			memcpy(port->interrupt_out_buffer,
-					priv->buf + priv->cur_pos, length);
-			port->interrupt_out_urb->transfer_buffer_length = length;
+	/* only send complete block */
+	if (kobil_apdu_complete(priv)) {
+		priv->writing = true;
+		priv->cur_pos = 0;
+		if (kobil_is_half_duplex(priv) && priv->reading)
+			unlink_read = true;
+		else
+			result = kobil_submit_write_urb(port);
+	}
+	spin_unlock_irqrestore(&priv->lock, flags);
 
-			priv->cur_pos = priv->cur_pos + length;
-			result = usb_submit_urb(port->interrupt_out_urb,
-					GFP_ATOMIC);
-			dev_dbg(&port->dev, "%s - Send write URB returns: %i\n", __func__, result);
-			todo = priv->filled - priv->cur_pos;
+	if (unlink_read)
+		usb_unlink_urb(port->interrupt_in_urb);
 
-			if (todo > 0)
-				msleep(24);
-		}
-
-		priv->filled = 0;
-		priv->cur_pos = 0;
+	if (result < 0)
+		return result;
 
-		/* start reading (except TWIN and KAAN SIM) */
-		if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-				priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
-			result = usb_submit_urb(port->interrupt_in_urb,
-					GFP_ATOMIC);
-			dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
-		}
-	}
 	return count;
 }
 
 
 static unsigned int kobil_write_room(struct tty_struct *tty)
 {
-	/* FIXME */
-	return 8;
+	struct usb_serial_port *port = tty->driver_data;
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+	unsigned long flags;
+	unsigned int room = 0;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	if (priv->is_open && !priv->writing)
+		room = KOBIL_BUF_LENGTH - priv->filled;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
+	return room;
+}
+
+
+static unsigned int kobil_chars_in_buffer(struct tty_struct *tty)
+{
+	struct usb_serial_port *port = tty->driver_data;
+	struct kobil_private *priv = usb_get_serial_port_data(port);
+	unsigned long flags;
+	unsigned int chars = 0;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	if (priv->is_open && priv->writing)
+		chars = priv->filled - priv->cur_pos;
+	spin_unlock_irqrestore(&priv->lock, flags);
+
+	return chars;
 }
 
 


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
