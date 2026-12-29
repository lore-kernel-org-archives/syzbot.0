Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548764;
	b=1gBA3Yuowvo2XZzEL2x8pPc5NUXyaHeqAvCjgBdXoGqTa6L2xiP1TWAWnHauEwLIXCj8
	 mM5WxAAXz5wyWVA/Zt0duMM0RHGS6aJSBErOywhHBtxhRLJi4puK6jlri1lgxPyrYpVO/
	 aAeUpmE7UYp8ai3h9hqnyYp5Pj47n+MWkprm8kfRrGnhMRquGDudBtIFN03WGPfp98lc5
	 elNkr8ls6LgTLn2S6xa50GcOgpRiLQcRyfg4fzQ/1/by9vHsjl4S7YdJWxT+J+/8HuabK
	 wIx/1ioiBeQdrN+kqUWZkDsVoopUHhkmWL7275CZv+GELRHsfOBy9JWZYUDnpiKLzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=KRWdLciBU22IKc5j2SXoJoBLkf8dRI3ItHz/RdiMfG4=;
	b=phZ9/zK1raEDrV1NehhXUp95Bhr4fhSsmqxU72RGkNfhSaWVXkcTScQyRcd4lQ6b8ELx
	 1GRfI3yWWuGSX/IR6cHRgmrE0tHShCKLgGwvnV3v/qzS1YS+7HusJvOu830bhvAwC04In
	 v12JoGLq3P7AVVWkyeRlwCdkqnYXaIld2a+H2kxqvQhxUts+UUK/tS6CkKfXNM2R4ct40
	 q18O+ZhDMuZRkGT/W5Ie1EwJeVzIEm5Cj7BjSwPIRRhZDxpMpqWOqpBUv+moLve6+G0am
	 m+KJQ0ZxSwofNSHc9+wVBdruu2Dv0n9XBqIetzSfQSzmauRHdVXCOS8XfqHzl6Q7qNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWuhXjON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 02313606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 12:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWuhXjON
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BED131F000D9;
	Tue, 29 Dec 2026 12:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548763;
	bh=KRWdLciBU22IKc5j2SXoJoBLkf8dRI3ItHz/RdiMfG4=;
	h=From:To:Cc:Subject:Date;
	b=VWuhXjONVaZhwlFq5YQtoIQmJPnbkamEatmMzWJyzZTF6BELeXR7DIqwiNrlIG49H
	 I+hDgYZr9YSJvtsQzKGLgIf+3hmjNKO5fJxZTJYu7C8DnJu/XjQHUiV2j/PFZosGd7
	 1k438b+NWnNBbF4u/wYcQ70Iu8sIw8iIH7AEe4CyqnsfXBQ/ywKHwJ71CuRQbmv8mu
	 QAZ6MxFssUmbVfatt7Rso+PHhVE8dJ9zZy07fnXR8h58JK5fowV1JPLmZOGXTKpIST
	 jCYdmYcZKTb6mCJFrynJh6djxxHtR4mFh2AkmCewt7zXIabCCDpZd4GUZmF6p2YbRq
	 m2SwXBxvlQXjw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] USB: serial: fix tty_port use-after-free on open
Message-ID: <05453609-39ba-4f17-b2e3-9a8da9b08803@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 12:52:43 +0000 (UTC)

Since commit 79ef51894a8d ("USB: serial: use tty_port_register_device()"),
serial_install() calls tty_standard_install() instead of
tty_port_install(), leaving tty->port NULL so tty_init_dev() falls back to
driver->ports[idx]. That slot is populated by tty_port_register_device() in
usb_serial_device_probe(), but tty_unregister_device() in
usb_serial_device_remove() does not clear it, so once destroy_serial()
frees the disconnected port, usb_serial_tty_driver->ports[minor] points to
freed memory. On a subsequent probe reusing that minor, allocate_minors()
publishes the new port in serial_minors before device_add() runs
usb_serial_device_probe() and updates driver->ports[minor]. A concurrent
open (or an open after port probe or device_add() fails) can have
serial_install() succeed with the new port from serial_minors while
tty_init_dev() falls back to the freed old tty_port and writes
tty->port->itty, causing a KASAN slab-use-after-free in tty_init_dev().

Switch serial_install() back to tty_port_install() so tty->port and its
flip workqueue are always bound directly to the refcount-pinned port
returned by usb_serial_port_get_by_minor(), and stop populating
usb_serial_tty_driver->ports[] by using tty_register_device() and
tty_unregister_device() via new usb_serial_port_register_tty() and
usb_serial_port_unregister_tty() helpers. To avoid exposing unprobed or
failed ports through serial_minors, allocate_minors() now reserves minor
IDs with NULL entries, and usb_serial_port_get_by_minor() requires both
!serial->disconnected and a new port->registered flag in struct
usb_serial_port under serial->disc_mutex.

usb_serial_port_register_tty() publishes the port into serial_minors under
table_lock and serial->disc_mutex, drops table_lock, and holds
serial->disc_mutex across tty_register_device() while port->registered
remains false. On success it sets port->registered to true before
unlocking; on failure it unlocks serial->disc_mutex and restores the
serial_minors slot to NULL under table_lock.
usb_serial_port_unregister_tty() clears port->registered and resets the
slot to NULL under both locks before calling tty_unregister_device().
Keeping port->registered false across tty_register_device() prevents
usb_serial_port_get_by_minor() callers (serial_install(),
serial_proc_show(), and usb_console_setup()) from using an unregistered or
failed port, and serializes serial_install() against the
TTY_DRIVER_RESET_SAVED_TERMIOS reset in tty_register_device_attr(), while
preserving the existing table_lock to serial->disc_mutex lock order.

Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0888f44b321fa5de2e05
Link: https://syzkaller.appspot.com/ai_job?id=dca8f6cd-b3b5-412a-a76f-d2a230d140c5
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: "Johan Hovold" <johan@kernel.org>
To: <linux-usb@vger.kernel.org>

---
diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
index ea1fe5d1e..e1a976abf 100644
--- a/drivers/usb/serial/bus.c
+++ b/drivers/usb/serial/bus.c
@@ -50,8 +50,7 @@ static int usb_serial_device_probe(struct device *dev)
 	}
 
 	minor = port->minor;
-	tty_dev = tty_port_register_device(&port->port, usb_serial_tty_driver,
-					   minor, dev);
+	tty_dev = usb_serial_port_register_tty(port);
 	if (IS_ERR(tty_dev)) {
 		retval = PTR_ERR(tty_dev);
 		goto err_port_remove;
@@ -90,7 +89,7 @@ static void usb_serial_device_remove(struct device *dev)
 	autopm_err = usb_autopm_get_interface(port->serial->interface);
 
 	minor = port->minor;
-	tty_unregister_device(usb_serial_tty_driver, minor);
+	usb_serial_port_unregister_tty(port);
 
 	driver = port->serial->type;
 	if (driver->port_remove)
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f0..4597351af 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -51,9 +51,9 @@ static DEFINE_MUTEX(table_lock);
 static LIST_HEAD(usb_serial_driver_list);
 
 /*
- * Look up the serial port structure.  If it is found and it hasn't been
- * disconnected, return with the parent usb_serial structure's disc_mutex held
- * and its refcount incremented.  Otherwise return NULL.
+ * Look up the serial port structure.  If it is found, registered, and hasn't
+ * been disconnected, return with the parent usb_serial structure's disc_mutex
+ * held and its refcount incremented.  Otherwise return NULL.
  */
 struct usb_serial_port *usb_serial_port_get_by_minor(unsigned minor)
 {
@@ -67,7 +67,7 @@ struct usb_serial_port *usb_serial_port_get_by_minor(unsigned minor)
 
 	serial = port->serial;
 	mutex_lock(&serial->disc_mutex);
-	if (serial->disconnected) {
+	if (serial->disconnected || !port->registered) {
 		mutex_unlock(&serial->disc_mutex);
 		port = NULL;
 	} else {
@@ -89,7 +89,7 @@ static int allocate_minors(struct usb_serial *serial, int num_ports)
 	mutex_lock(&table_lock);
 	for (i = 0; i < num_ports; ++i) {
 		port = serial->port[i];
-		minor = idr_alloc(&serial_minors, port, 0,
+		minor = idr_alloc(&serial_minors, NULL, 0,
 					USB_SERIAL_TTY_MINORS, GFP_KERNEL);
 		if (minor < 0)
 			goto error;
@@ -118,6 +118,47 @@ static void release_minors(struct usb_serial *serial)
 	serial->minors_reserved = 0;
 }
 
+struct device *usb_serial_port_register_tty(struct usb_serial_port *port)
+{
+	struct usb_serial *serial = port->serial;
+	unsigned int minor = port->minor;
+	struct device *tty_dev;
+
+	mutex_lock(&table_lock);
+	mutex_lock(&serial->disc_mutex);
+	idr_replace(&serial_minors, port, minor);
+	mutex_unlock(&table_lock);
+
+	tty_dev = tty_register_device(usb_serial_tty_driver, minor, &port->dev);
+	if (IS_ERR(tty_dev)) {
+		mutex_unlock(&serial->disc_mutex);
+		mutex_lock(&table_lock);
+		idr_replace(&serial_minors, NULL, minor);
+		mutex_unlock(&table_lock);
+		return tty_dev;
+	}
+
+	port->registered = true;
+	mutex_unlock(&serial->disc_mutex);
+
+	return tty_dev;
+}
+
+void usb_serial_port_unregister_tty(struct usb_serial_port *port)
+{
+	struct usb_serial *serial = port->serial;
+	unsigned int minor = port->minor;
+
+	mutex_lock(&table_lock);
+	mutex_lock(&serial->disc_mutex);
+	port->registered = false;
+	idr_replace(&serial_minors, NULL, minor);
+	mutex_unlock(&serial->disc_mutex);
+	mutex_unlock(&table_lock);
+
+	tty_unregister_device(usb_serial_tty_driver, minor);
+}
+
 int usb_serial_claim_interface(struct usb_serial *serial, struct usb_interface *intf)
 {
 	struct usb_driver *driver = serial->type->usb_driver;
@@ -226,7 +267,7 @@ static int serial_install(struct tty_driver *driver, struct tty_struct *tty)
 
 	init_termios = (driver->termios[idx] == NULL);
 
-	retval = tty_standard_install(driver, tty);
+	retval = tty_port_install(&port->port, driver, tty);
 	if (retval)
 		goto err_put_module;
 
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 5866f19d3..496313ada 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -29,6 +29,7 @@
  * @lock: spinlock to grab when updating portions of this structure.
  * @minor: the minor number of the port
  * @port_number: the struct usb_serial port number of this port (starts at 0)
+ * @registered: true when the tty device is registered
  * @interrupt_in_buffer: pointer to the interrupt in buffer for this port.
  * @interrupt_in_urb: pointer to the interrupt in struct urb for this port.
  * @interrupt_in_endpointAddress: endpoint address for the interrupt in pipe
@@ -70,6 +71,7 @@ struct usb_serial_port {
 	spinlock_t		lock;
 	u32			minor;
 	u8			port_number;
+	bool			registered;
 
 	unsigned char		*interrupt_in_buffer;
 	struct urb		*interrupt_in_urb;
@@ -344,6 +346,8 @@ static inline void usb_serial_console_disconnect(struct usb_serial *serial) {}
 
 /* Functions needed by other parts of the usbserial core */
 struct usb_serial_port *usb_serial_port_get_by_minor(unsigned int minor);
+struct device *usb_serial_port_register_tty(struct usb_serial_port *port);
+void usb_serial_port_unregister_tty(struct usb_serial_port *port);
 void usb_serial_put(struct usb_serial *serial);
 
 int usb_serial_claim_interface(struct usb_serial *serial, struct usb_interface *intf);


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
