Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798141768;
	b=gP5yjpmEAX7WvVrYnEcU966pcaAF4Wtlk3HJ7SJERkXXMjMIVQUZkbBSdQmvIUpkKTq0
	 tSmPmi5Zwo8DIMgfVNy0lS2klDsP/5t86d60V8cqdwgvagacejDmNwwglJA1IaDrsqKwY
	 ZWeXgcC89V+iw0yTAyqktGmy73ZiQ1YqFBWQ7ESo3R44N2KxHqQ1XTWapGzm81qPwZhZT
	 zRoNFBXXVJszpO0Raxdhds9TNVwX1sqmc+XtBVd7D7ggBqT/aNC1lrOAXl2ec6H9s9XkI
	 /J4djZoZg6AVeNVO1ZGyyjwjX9/nk20oyJx1f9HROJ6R04ekX9+iFFQvx8iEr6v0IgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=M+ShQcVt0M5LoRORJvX2i+xqeODhlpIlgYssW3TodyI=;
	b=K6R03F8OZFxo3e17l5HhsEjlfb3KUYqcpJnEJT8/neqI72ywds7Z6MyFNiAmYOHh3AYi
	 cdi3l0iHT4T11lQ7/hLkGiHBwQhFl6E9NY/herrrz8PxN2zEttWkIFdc65Q0aCrsFqjwY
	 faJbt5hKUaCP8g+tk9NumZ5SWH3mbozYtRt0s13tQG9Xk9c6U9bz+3nqfbMGTIZ4cNOC9
	 aGOhAWMpMHXHqizaEhnTs3rPqdyE2apSNXk+f9SXSWN5BO7d2cNVNb7HyOj9kNEInG/pK
	 GEOmY8Bt5ReDlsv5LbJtcnVVMW/hqmQNZRergGkWY+uNX9iLsg3ajqsfDwOPGa5NFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pch0jcoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E4AB6606A31F
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 19:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pch0jcoS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5A49D1F000DA;
	Thu, 24 Dec 2026 19:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798141767;
	bh=M+ShQcVt0M5LoRORJvX2i+xqeODhlpIlgYssW3TodyI=;
	h=From:To:Cc:Subject:Date;
	b=Pch0jcoSvZ9dOWwwjV7DLOpe2B/hfNpotCyn5RExfAYJOJt/W6VtQ1IRi3cRL609+
	 umHj7xOpCOHonDcwG6joZRtDAVSSxSiLt5fW/RdQ9GSVeVyKRnihU4L3wXLJQsb+GA
	 r0+1drb6jcu7MD1M66lfZ7VdLzRWXrfrj+PRS3m7OMYQpwxQ6Zo5elNEalTeBrB51i
	 YdE46tinPwXymOMJWSVUw9l8QTOQbABHKvjPb7L2/WsxXEOLARJ2OxZqacyNW/zKQo
	 l9M6iHRUNXcWi9ylNJ5kdjrZe6dGwrl/ou31Ezfm/vkPUCodvaYKDlWrVNxjtiP6Ij
	 sRx/nlnFiPNdQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: dvb-usb-v2: fix active_fe init order and state races
Message-ID: <e23894f1-7015-48fa-8d93-5fef907aa7b4@mail.kernel.org>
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
Date: Thu, 24 Dec 2026 19:49:27 +0000 (UTC)

In dvb-usb-v2, dvb_usbv2_adapter_dvb_init() registers the demux device
before dvb_usbv2_adapter_frontend_init() sets adap->active_fe to -1.
Because dvb_usbv2_probe() zero-initializes struct dvb_usb_device via
kzalloc_obj(), adap->active_fe is initially 0 while adap->fe[] entries are
NULL. If userspace opens the demux device and starts a feed before frontend
initialization finishes, or when frontend attachment fails,
dvb_usb_start_feed() sees adap->active_fe != -1 and passes NULL adap->fe[0]
to driver callbacks such as get_stream_config() or streaming_ctrl(). This
triggers a KASAN null-ptr-deref in mxl111sf_get_stream_config_mercury()
when accessing fe->id.

In addition, adap->active_fe, adap->feed_count, and adap->state_bits
(ADAP_INIT, ADAP_SLEEP, ADAP_STREAMING) are accessed without
synchronization between dvb_usb_start_feed()/dvb_usb_stop_feed() and
dvb_usb_fe_init()/dvb_usb_fe_sleep(). ADAP_SLEEP is never waited on,
dvb_usb_start_feed() re-reads adap->active_fe after checking it and can
index adap->fe[-1] if dvb_usb_fe_sleep() clears active_fe concurrently
(which can also leave feed_count and ADAP_STREAMING stuck if
dvb_usb_stop_feed() returns early on active_fe == -1), and
dvb_usb_fe_init() sets adap->active_fe before setting ADAP_INIT without
resetting it on failure.

Initialize adap->active_fe to -1 and initialize a new per-adapter
state_mutex in dvb_usbv2_probe() for all adapter slots before exposing DVB
devices, and remove the late initialization from
dvb_usbv2_adapter_frontend_init(). Add dvb_usb_wait_on_bits() to release
state_mutex while waiting on state bits with wait_on_bit() and recheck them
after reacquiring the mutex. Because state_mutex is only held for short
state transitions and never across blocking waits, USB/hardware callbacks,
or userspace lifetimes, it avoids deadlocking stop_feed or frontend
transitions.

In dvb_usb_start_feed(), wait for ADAP_INIT and ADAP_SLEEP to clear,
validate that active_fe is in range and adap->fe[active_fe] is non-NULL,
cache the frontend pointer, increment feed_count, and set ADAP_STREAMING on
the first feed; also check usb_urb_submitv2() return value and add
reverse-order error unwinding that rolls back feed_count and clears
ADAP_STREAMING with wake_up_bit(). In dvb_usb_stop_feed(), gate entry on
feed_count instead of active_fe == -1, protect the feed_count decrement and
ADAP_STREAMING clear with state_mutex, and skip streaming_ctrl() if the
cached frontend pointer is NULL.

In dvb_usb_fe_init(), wait for ADAP_INIT, ADAP_SLEEP, and (when switching
from another active frontend) ADAP_STREAMING before setting ADAP_INIT, and
publish adap->active_fe only on success before clearing ADAP_INIT,
resetting it to -1 on error if not streaming. In dvb_usb_fe_sleep(), wait
for ADAP_INIT, ADAP_SLEEP, and ADAP_STREAMING to clear before setting
ADAP_SLEEP and clearing active_fe for that frontend, then clear ADAP_SLEEP
and wake waiters under state_mutex on exit. Finally, reset adap->active_fe
to -1 and clear adap->fe[] under state_mutex during frontend detach and
exit paths, and set adap->dvb_adap.mfe_shared before registering frontends
so multi-frontend locking is in place before frontend nodes are exposed.

Fixes: e48b2a68617c ("[media] dvb_usb_v2: frontend switching changes")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+ce4084386254f5aaa9e8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ce4084386254f5aaa9e8
Link: https://syzkaller.appspot.com/ai_job?id=3fe7175b-3e4e-4397-b9fa-a23441b5829e
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Antti Palosaari" <crope@iki.fi>
Cc: "Hans Verkuil" <hverkuil+cisco@kernel.org>
Cc: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: "Sean Young" <sean@mess.org>

---
diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb.h b/drivers/media/usb/dvb-usb-v2/dvb_usb.h
index ecdc20d45..ad1927cd2 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb.h
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb.h
@@ -11,6 +11,7 @@
 
 #include <linux/usb/input.h>
 #include <linux/firmware.h>
+#include <linux/mutex.h>
 #include <media/rc-core.h>
 #include <media/media-device.h>
 
@@ -318,6 +319,7 @@ struct usb_data_stream {
  * @max_feed_count: maimum feed count device can handle
  * @active_fe: active frontend
  * @state_bits: status bits
+ * @state_mutex: protects active_fe, feed_count, and state_bits transitions
  * @dvb_adap: adapter dvb_adapter
  * @dmxdev: adapter dmxdev
  * @demux: adapter software demuxer
@@ -340,6 +342,7 @@ struct dvb_usb_adapter {
 #define ADAP_SLEEP               1
 #define ADAP_STREAMING           2
 	unsigned long state_bits;
+	struct mutex state_mutex;
 
 	/* dvb */
 	struct dvb_adapter   dvb_adap;
diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
index bd86d2504..81d45ec48 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
@@ -7,6 +7,9 @@
  */
 
 #include "dvb_usb_common.h"
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/lockdep.h>
 #include <media/media-device.h>
 
 static int dvb_usbv2_disable_rc_polling;
@@ -239,41 +242,67 @@ static int dvb_usbv2_adapter_stream_exit(struct dvb_usb_adapter *adap)
 	return usb_urb_exitv2(&adap->stream);
 }
 
+static void dvb_usb_wait_on_bits(struct dvb_usb_adapter *adap,
+				 unsigned long mask)
+{
+	lockdep_assert_held(&adap->state_mutex);
+
+	while (READ_ONCE(adap->state_bits) & mask) {
+		int bit;
+
+		mutex_unlock(&adap->state_mutex);
+		for_each_set_bit(bit, &mask, BITS_PER_LONG)
+			wait_on_bit(&adap->state_bits, bit,
+				    TASK_UNINTERRUPTIBLE);
+		mutex_lock(&adap->state_mutex);
+	}
+}
+
 static int dvb_usb_start_feed(struct dvb_demux_feed *dvbdmxfeed)
 {
 	struct dvb_usb_adapter *adap = dvbdmxfeed->demux->priv;
 	struct dvb_usb_device *d = adap_to_d(adap);
-	int ret = 0;
+	struct dvb_frontend *fe;
+	int ret = 0, active_fe;
+	bool first_feed;
 	struct usb_data_stream_properties stream_props;
+
+	scoped_guard(mutex, &adap->state_mutex) {
+		dvb_usb_wait_on_bits(adap, BIT(ADAP_INIT) | BIT(ADAP_SLEEP));
+
+		active_fe = adap->active_fe;
+		if (active_fe < 0 || active_fe >= MAX_NO_OF_FE_PER_ADAP ||
+		    !adap->fe[active_fe])
+			return -EINVAL;
+
+		fe = adap->fe[active_fe];
+		first_feed = (adap->feed_count++ == 0);
+		if (first_feed)
+			set_bit(ADAP_STREAMING, &adap->state_bits);
+	}
+
 	dev_dbg(&d->udev->dev,
 			"%s: adap=%d active_fe=%d feed_type=%d setting pid [%s]: %04x (%04d) at index %d\n",
-			__func__, adap->id, adap->active_fe, dvbdmxfeed->type,
+			__func__, adap->id, active_fe, dvbdmxfeed->type,
 			adap->pid_filtering ? "yes" : "no", dvbdmxfeed->pid,
 			dvbdmxfeed->pid, dvbdmxfeed->index);
 
-	/* wait init is done */
-	wait_on_bit(&adap->state_bits, ADAP_INIT, TASK_UNINTERRUPTIBLE);
-
-	if (adap->active_fe == -1)
-		return -EINVAL;
-
 	/* skip feed setup if we are already feeding */
-	if (adap->feed_count++ > 0)
+	if (!first_feed)
 		goto skip_feed_start;
 
-	/* set 'streaming' status bit */
-	set_bit(ADAP_STREAMING, &adap->state_bits);
-
 	/* resolve input and output streaming parameters */
 	if (d->props->get_stream_config) {
 		memcpy(&stream_props, &adap->props->stream,
 				sizeof(struct usb_data_stream_properties));
-		ret = d->props->get_stream_config(adap->fe[adap->active_fe],
-				&adap->ts_type, &stream_props);
-		if (ret)
+		ret = d->props->get_stream_config(fe, &adap->ts_type,
+				&stream_props);
+		if (ret) {
 			dev_err(&d->udev->dev,
 					"%s: get_stream_config() failed=%d\n",
 					KBUILD_MODNAME, ret);
+			goto err_clear_streaming;
+		}
 	} else {
 		stream_props = adap->props->stream;
 	}
@@ -292,24 +321,30 @@ static int dvb_usb_start_feed(struct dvb_demux_feed *dvbdmxfeed)
 	}
 
 	/* submit USB streaming packets */
-	usb_urb_submitv2(&adap->stream, &stream_props);
+	ret = usb_urb_submitv2(&adap->stream, &stream_props);
+	if (ret)
+		goto err_clear_streaming;
 
 	/* enable HW PID filter */
 	if (adap->pid_filtering && adap->props->pid_filter_ctrl) {
 		ret = adap->props->pid_filter_ctrl(adap, 1);
-		if (ret)
+		if (ret) {
 			dev_err(&d->udev->dev,
 					"%s: pid_filter_ctrl() failed=%d\n",
 					KBUILD_MODNAME, ret);
+			goto err_kill_urbs;
+		}
 	}
 
 	/* ask device to start streaming */
 	if (d->props->streaming_ctrl) {
-		ret = d->props->streaming_ctrl(adap->fe[adap->active_fe], 1);
-		if (ret)
+		ret = d->props->streaming_ctrl(fe, 1);
+		if (ret) {
 			dev_err(&d->udev->dev,
 					"%s: streaming_ctrl() failed=%d\n",
 					KBUILD_MODNAME, ret);
+			goto err_pid_filter_ctrl;
+		}
 	}
 skip_feed_start:
 
@@ -317,30 +352,65 @@ static int dvb_usb_start_feed(struct dvb_demux_feed *dvbdmxfeed)
 	if (adap->pid_filtering && adap->props->pid_filter) {
 		ret = adap->props->pid_filter(adap, dvbdmxfeed->index,
 				dvbdmxfeed->pid, 1);
-		if (ret)
+		if (ret) {
 			dev_err(&d->udev->dev, "%s: pid_filter() failed=%d\n",
 					KBUILD_MODNAME, ret);
+			if (first_feed)
+				goto err_streaming_ctrl;
+			goto err_clear_streaming;
+		}
 	}
 
-	if (ret)
-		dev_dbg(&d->udev->dev, "%s: failed=%d\n", __func__, ret);
-	return ret;
+	return 0;
+
+err_streaming_ctrl:
+	if (d->props->streaming_ctrl)
+		d->props->streaming_ctrl(fe, 0);
+err_pid_filter_ctrl:
+	if (adap->pid_filtering && adap->props->pid_filter_ctrl)
+		adap->props->pid_filter_ctrl(adap, 0);
+err_kill_urbs:
+	usb_urb_killv2(&adap->stream);
+err_clear_streaming:
+	scoped_guard(mutex, &adap->state_mutex) {
+		adap->feed_count--;
+		if (first_feed) {
+			clear_bit(ADAP_STREAMING, &adap->state_bits);
+			/*
+			 * Order clear_bit(ADAP_STREAMING) before
+			 * wake_up_bit(), pairing with wait_on_bit().
+			 */
+			smp_mb__after_atomic();
+			wake_up_bit(&adap->state_bits, ADAP_STREAMING);
+		}
+	}
+	dev_dbg(&d->udev->dev, "%s: failed=%d\n", __func__, ret);
+	return ret < 0 ? ret : -EIO;
 }
 
 static int dvb_usb_stop_feed(struct dvb_demux_feed *dvbdmxfeed)
 {
 	struct dvb_usb_adapter *adap = dvbdmxfeed->demux->priv;
 	struct dvb_usb_device *d = adap_to_d(adap);
-	int ret = 0;
+	struct dvb_frontend *fe;
+	int ret = 0, active_fe;
+	bool last_feed;
+
+	scoped_guard(mutex, &adap->state_mutex) {
+		if (!adap->feed_count)
+			return -EINVAL;
+
+		active_fe = adap->active_fe;
+		fe = (active_fe >= 0 && active_fe < MAX_NO_OF_FE_PER_ADAP) ?
+				adap->fe[active_fe] : NULL;
+	}
+
 	dev_dbg(&d->udev->dev,
 			"%s: adap=%d active_fe=%d feed_type=%d setting pid [%s]: %04x (%04d) at index %d\n",
-			__func__, adap->id, adap->active_fe, dvbdmxfeed->type,
+			__func__, adap->id, active_fe, dvbdmxfeed->type,
 			adap->pid_filtering ? "yes" : "no", dvbdmxfeed->pid,
 			dvbdmxfeed->pid, dvbdmxfeed->index);
 
-	if (adap->active_fe == -1)
-		return -EINVAL;
-
 	/* remove PID from device HW PID filter */
 	if (adap->pid_filtering && adap->props->pid_filter) {
 		ret = adap->props->pid_filter(adap, dvbdmxfeed->index,
@@ -351,12 +421,14 @@ static int dvb_usb_stop_feed(struct dvb_demux_feed *dvbdmxfeed)
 	}
 
 	/* we cannot stop streaming until last PID is removed */
-	if (--adap->feed_count > 0)
+	scoped_guard(mutex, &adap->state_mutex)
+		last_feed = (--adap->feed_count == 0);
+	if (!last_feed)
 		goto skip_feed_stop;
 
 	/* ask device to stop streaming */
-	if (d->props->streaming_ctrl) {
-		ret = d->props->streaming_ctrl(adap->fe[adap->active_fe], 0);
+	if (d->props->streaming_ctrl && fe) {
+		ret = d->props->streaming_ctrl(fe, 0);
 		if (ret)
 			dev_err(&d->udev->dev,
 					"%s: streaming_ctrl() failed=%d\n",
@@ -376,9 +448,15 @@ static int dvb_usb_stop_feed(struct dvb_demux_feed *dvbdmxfeed)
 	usb_urb_killv2(&adap->stream);
 
 	/* clear 'streaming' status bit */
-	clear_bit(ADAP_STREAMING, &adap->state_bits);
-	smp_mb__after_atomic();
-	wake_up_bit(&adap->state_bits, ADAP_STREAMING);
+	scoped_guard(mutex, &adap->state_mutex) {
+		clear_bit(ADAP_STREAMING, &adap->state_bits);
+		/*
+		 * Order clear_bit(ADAP_STREAMING) before wake_up_bit(),
+		 * pairing with wait_on_bit().
+		 */
+		smp_mb__after_atomic();
+		wake_up_bit(&adap->state_bits, ADAP_STREAMING);
+	}
 skip_feed_stop:
 
 	if (ret)
@@ -560,8 +638,21 @@ static int dvb_usb_fe_init(struct dvb_frontend *fe)
 			fe->id);
 
 	if (!adap->suspend_resume_active) {
-		adap->active_fe = fe->id;
-		set_bit(ADAP_INIT, &adap->state_bits);
+		scoped_guard(mutex, &adap->state_mutex) {
+			while ((READ_ONCE(adap->state_bits) &
+				(BIT(ADAP_INIT) | BIT(ADAP_SLEEP))) ||
+			       (test_bit(ADAP_STREAMING, &adap->state_bits) &&
+				adap->active_fe != -1 &&
+				adap->active_fe != fe->id)) {
+				unsigned long mask = BIT(ADAP_INIT) |
+						     BIT(ADAP_SLEEP);
+				if (adap->active_fe != -1 &&
+				    adap->active_fe != fe->id)
+					mask |= BIT(ADAP_STREAMING);
+				dvb_usb_wait_on_bits(adap, mask);
+			}
+			set_bit(ADAP_INIT, &adap->state_bits);
+		}
 	}
 
 	ret = dvb_usbv2_device_power_ctrl(d, 1);
@@ -581,9 +672,19 @@ static int dvb_usb_fe_init(struct dvb_frontend *fe)
 	}
 err:
 	if (!adap->suspend_resume_active) {
-		clear_bit(ADAP_INIT, &adap->state_bits);
-		smp_mb__after_atomic();
-		wake_up_bit(&adap->state_bits, ADAP_INIT);
+		scoped_guard(mutex, &adap->state_mutex) {
+			if (!ret)
+				adap->active_fe = fe->id;
+			else if (!test_bit(ADAP_STREAMING, &adap->state_bits))
+				adap->active_fe = -1;
+			clear_bit(ADAP_INIT, &adap->state_bits);
+			/*
+			 * Order clear_bit(ADAP_INIT) before wake_up_bit(),
+			 * pairing with wait_on_bit().
+			 */
+			smp_mb__after_atomic();
+			wake_up_bit(&adap->state_bits, ADAP_INIT);
+		}
 	}
 
 	dev_dbg(&d->udev->dev, "%s: ret=%d\n", __func__, ret);
@@ -592,16 +693,21 @@ static int dvb_usb_fe_init(struct dvb_frontend *fe)
 
 static int dvb_usb_fe_sleep(struct dvb_frontend *fe)
 {
-	int ret;
+	int ret = 0;
 	struct dvb_usb_adapter *adap = fe->dvb->priv;
 	struct dvb_usb_device *d = adap_to_d(adap);
 	dev_dbg(&d->udev->dev, "%s: adap=%d fe=%d\n", __func__, adap->id,
 			fe->id);
 
 	if (!adap->suspend_resume_active) {
-		set_bit(ADAP_SLEEP, &adap->state_bits);
-		wait_on_bit(&adap->state_bits, ADAP_STREAMING,
-				TASK_UNINTERRUPTIBLE);
+		scoped_guard(mutex, &adap->state_mutex) {
+			dvb_usb_wait_on_bits(adap, BIT(ADAP_INIT) |
+						   BIT(ADAP_SLEEP) |
+						   BIT(ADAP_STREAMING));
+			set_bit(ADAP_SLEEP, &adap->state_bits);
+			if (adap->active_fe == fe->id)
+				adap->active_fe = -1;
+		}
 	}
 
 	if (adap->fe_sleep[fe->id]) {
@@ -620,10 +726,15 @@ static int dvb_usb_fe_sleep(struct dvb_frontend *fe)
 
 err:
 	if (!adap->suspend_resume_active) {
-		adap->active_fe = -1;
-		clear_bit(ADAP_SLEEP, &adap->state_bits);
-		smp_mb__after_atomic();
-		wake_up_bit(&adap->state_bits, ADAP_SLEEP);
+		scoped_guard(mutex, &adap->state_mutex) {
+			clear_bit(ADAP_SLEEP, &adap->state_bits);
+			/*
+			 * Order clear_bit(ADAP_SLEEP) before wake_up_bit(),
+			 * pairing with wait_on_bit().
+			 */
+			smp_mb__after_atomic();
+			wake_up_bit(&adap->state_bits, ADAP_SLEEP);
+		}
 	}
 
 	dev_dbg(&d->udev->dev, "%s: ret=%d\n", __func__, ret);
@@ -636,9 +747,6 @@ static int dvb_usbv2_adapter_frontend_init(struct dvb_usb_adapter *adap)
 	struct dvb_usb_device *d = adap_to_d(adap);
 	dev_dbg(&d->udev->dev, "%s: adap=%d\n", __func__, adap->id);
 
-	memset(adap->fe, 0, sizeof(adap->fe));
-	adap->active_fe = -1;
-
 	if (d->props->frontend_attach) {
 		ret = d->props->frontend_attach(adap);
 		if (ret < 0) {
@@ -654,6 +762,10 @@ static int dvb_usbv2_adapter_frontend_init(struct dvb_usb_adapter *adap)
 		goto err;
 	}
 
+	/* use exclusive FE lock if there is multiple shared FEs */
+	if (adap->fe[1])
+		adap->dvb_adap.mfe_shared = 1;
+
 	for (i = 0; i < MAX_NO_OF_FE_PER_ADAP && adap->fe[i]; i++) {
 		adap->fe[i]->id = i;
 		/* re-assign sleep and wakeup functions */
@@ -695,11 +807,17 @@ static int dvb_usbv2_adapter_frontend_init(struct dvb_usb_adapter *adap)
 		dvb_unregister_frontend(adap->fe[i]);
 
 err_dvb_frontend_detach:
+	scoped_guard(mutex, &adap->state_mutex)
+		adap->active_fe = -1;
 	for (i = MAX_NO_OF_FE_PER_ADAP - 1; i >= 0; i--) {
-		if (adap->fe[i]) {
-			dvb_frontend_detach(adap->fe[i]);
+		struct dvb_frontend *fe;
+
+		scoped_guard(mutex, &adap->state_mutex) {
+			fe = adap->fe[i];
 			adap->fe[i] = NULL;
 		}
+		if (fe)
+			dvb_frontend_detach(fe);
 	}
 
 err:
@@ -714,10 +832,15 @@ static int dvb_usbv2_adapter_frontend_exit(struct dvb_usb_adapter *adap)
 
 	dev_dbg(&d->udev->dev, "%s: adap=%d\n", __func__, adap->id);
 
+	scoped_guard(mutex, &adap->state_mutex)
+		adap->active_fe = -1;
+
 	for (i = MAX_NO_OF_FE_PER_ADAP - 1; i >= 0; i--) {
 		if (adap->fe[i]) {
 			dvb_unregister_frontend(adap->fe[i]);
 			dvb_frontend_detach(adap->fe[i]);
+			scoped_guard(mutex, &adap->state_mutex)
+				adap->fe[i] = NULL;
 		}
 	}
 
@@ -806,10 +929,6 @@ static int dvb_usbv2_adapter_init(struct dvb_usb_device *d)
 		ret = dvb_usbv2_adapter_frontend_init(adap);
 		if (ret)
 			goto err;
-
-		/* use exclusive FE lock if there is multiple shared FEs */
-		if (adap->fe[1])
-			adap->dvb_adap.mfe_shared = 1;
 	}
 
 	return 0;
@@ -890,7 +1009,7 @@ static int dvb_usbv2_init(struct dvb_usb_device *d)
 int dvb_usbv2_probe(struct usb_interface *intf,
 		const struct usb_device_id *id)
 {
-	int ret;
+	int ret, i;
 	struct dvb_usb_device *d;
 	struct usb_device *udev = interface_to_usbdev(intf);
 	struct dvb_usb_driver_info *driver_info =
@@ -926,6 +1045,10 @@ int dvb_usbv2_probe(struct usb_interface *intf,
 
 	mutex_init(&d->usb_mutex);
 	mutex_init(&d->i2c_mutex);
+	for (i = 0; i < MAX_NO_OF_ADAPTER_PER_DEVICE; i++) {
+		d->adapter[i].active_fe = -1;
+		mutex_init(&d->adapter[i].state_mutex);
+	}
 
 	if (d->props->size_of_priv) {
 		d->priv = kzalloc(d->props->size_of_priv, GFP_KERNEL);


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
