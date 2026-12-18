Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613202;
	b=lwyaQWHTVbtqw/dE+MKcR4TEG1VuLeCJ+ihzHru0oKiSxwU/YIKUfMu9WLDf3Tb7TJKW
	 6jDBsB5w7H+2X4aZuiUKW/6pHTCfY//Yi90YqYl8tsyAIpWOGwLO8ElR+DMMlmoarFYqU
	 vi3ew9MjP6M+439Q4NvzhtXJvyZk74acJIVMKugn20mcj8cz/o4fCpVH2QTarueeSW60Q
	 Fc6BhBk7bEDNJ0nXt3s+GYUxmQ5QxI3J+WvU/OeUB/s4fxAPfQJ97c/hPqntKHeMQsJj3
	 PdpPgZVbJF1LTpc9o6ti5U2eJcp9T8mbHDQV0vjXOjWjdVKeXEqFmpDRedKKX6nQB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=GKu45zHOrhpGIwFRzBHu1jPwDSuT6PmovhhJmpwxZ48=;
	b=f1RJV8DtpMdBXony2piMYthYybFOzvx49O+ogT255EbJRuGWZrV66J2bElqSIGyv1iQy
	 l4Q9Oom8xwMPFxmubYgGNbNN4adZRHvbqmy/DGlhKDkrIFmt/yqTavRbOdIZKwZgko7Ri
	 9LQ4Nv4nWNfoZchsGMl0ZbNX2S6HOY6GwJzV9blBIA8GGuorAx42p458/JDEcw1UStxYn
	 RTOgp/k8J0Z4b3wy3TYIgxx2XeenO0299piEC+vk6RPyw+VV88k1FgKREnPRh8jJsKIL1
	 8geQXpPFdiZPsf5fiAel06IN4tJMxaGJiG20Ya2KMATWk52Ut7v+v8ouGJHtdRQ6HKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCFWLEZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A47F9606A332
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 17:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCFWLEZG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6266F1F000DB;
	Fri, 18 Dec 2026 17:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613202;
	bh=GKu45zHOrhpGIwFRzBHu1jPwDSuT6PmovhhJmpwxZ48=;
	h=From:To:Cc:Subject:Date;
	b=NCFWLEZGkpOFyLAbZJCFryb6sK2cpjORY409SZnAYH6G0B91G9k9TfZ3kQ7kGaXRr
	 PnoiEvLjYLOR+6E7rNa73w8tSVVzjl9fRtSRimEttel4JMnrw0gM2n7Ya14kG9Z7l/
	 EOh4zTSyYlmalf/cU/V9x8MYwQ09gSP77DSVXN1lTWejCT3OAoeBDAQ664qIYygcXH
	 Gb8CNF6OPMvA+SHgTOmDgi5+SwQySwAVYHoU7ElNkUNWcO31yAC236USRZMuQlyk0q
	 lJxTFyAGXn0GaNRIFGBs7/CxgwujO9OVmJii0OtUgYhzRgN4MuSK03N2Bc1oVTdHyC
	 6rCnSRWMDeuGQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] driver core: bind pre-assigned drivers regardless of drivers_autoprobe
Message-ID: <b73ae1ce-daa0-46ac-a67d-300916f56d9e@mail.kernel.org>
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
Date: Fri, 18 Dec 2026 17:00:02 +0000 (UTC)

A subsystem can assign dev->driver before registering the device with
device_add(), as usb_driver_claim_interface() does for secondary USB
interfaces. Because the device is not yet registered, driver-core binding
is deferred to device_add(), which calls device_initial_probe() ->
__device_attach() to invoke device_bind_driver() and attach
dev->p->knode_driver to the driver's device list.

Previously, device_initial_probe() gated the entire __device_attach() call
on sp->drivers_autoprobe. If drivers_autoprobe was disabled on the bus
before device_add() ran on a device with a pre-assigned dev->driver,
device_bind_driver() was skipped. That left a registered device with a
non-NULL dev->driver whose knode_driver remained unattached (n_klist ==
NULL). On subsequent unbind or device removal, __device_release_driver()
sees dev->driver and calls klist_remove(&dev->p->knode_driver), causing a
NULL pointer dereference in klist_put().

Move the autoprobe check into __device_attach() by adding an autoprobe
parameter so it only gates bus-driver scanning via bus_for_each_drv(),
while the pre-assigned dev->driver branch still runs under device_lock(dev)
to bind the driver or clear dev->driver on failure. Update device_attach()
to pass true for autoprobe, and change device_initial_probe() to check
!sp->no_drivers and pass sp->drivers_autoprobe into __device_attach().

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Link: https://syzkaller.appspot.com/ai_job?id=8dc1725b-171c-4a85-89bb-c31bcc7cf860
To: "Danilo Krummrich" <dakr@kernel.org>
To: <driver-core@lists.linux.dev>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: "Johan Hovold" <johan@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
To: "Kay Sievers" <kay.sievers@vrfy.org>

---
diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 521232519..a8d1d9665 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1098,7 +1098,7 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
 	put_device(dev);
 }
 
-static int __device_attach(struct device *dev, bool allow_async)
+static int __device_attach(struct device *dev, bool allow_async, bool autoprobe)
 {
 	int ret = 0;
 	bool async = false;
@@ -1118,7 +1118,7 @@ static int __device_attach(struct device *dev, bool allow_async)
 			device_set_driver(dev, NULL);
 			ret = 0;
 		}
-	} else {
+	} else if (autoprobe) {
 		struct device_attach_data data = {
 			.dev = dev,
 			.check_async = allow_async,
@@ -1174,7 +1174,7 @@ static int __device_attach(struct device *dev, bool allow_async)
  */
 int device_attach(struct device *dev)
 {
-	return __device_attach(dev, false);
+	return __device_attach(dev, false, true);
 }
 EXPORT_SYMBOL_GPL(device_attach);
 
@@ -1186,10 +1186,10 @@ void device_initial_probe(struct device *dev)
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
-		ret = __device_attach(dev, true);
+	if (!sp->no_drivers) {
+		ret = __device_attach(dev, true, sp->drivers_autoprobe);
 		if (ret == 2)
-			__device_attach(dev, false);
+			__device_attach(dev, false, sp->drivers_autoprobe);
 	}
 
 	subsys_put(sp);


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
