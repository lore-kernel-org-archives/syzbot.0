Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055579;
	b=ymKGmEJJPL7ntN+uY1oKAk5bz2l8mRRsUkKXHm77DK3rRa35LIFCasAEIQYuASonpEtC
	 eMd4uM5oqLKFbK0Lod7CVvLU9XBeHKZ9501CcFD9GNSXJ09UxWidbGpxZIu80lSzJVAMm
	 ZpKdWEH563nN4HXTUXrI1x83nKHSWVppP33jxIUrkFQF0XpcFW84jnpDbwaMB+SRVQIdu
	 EwYU3xwDagdZCYiTpmgSEIGpqrVwYt3e1Fpmsq239to+0JOraax1FHBG7rcWbBTDDtR0W
	 Azu+cH4I2iiNqguotw9r4fColqI7sPys2jkHjMVMMn8K5ynxLPPBidMJ/Hj1rNbYTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Nv+HYXSryrIV50KQDGlCaFvJaXFq0M3kxiFnzX4pHDc=;
	b=qOlDhtnO0nG0VPFIUivw9xPVs4HKj/yShTbqUITGaA5sbOZlXZVpxlGekYlAbbeAghRz
	 dw/WodCjjRPsJoP0PIY43ybDb8iNySzn3CtknMu2sncjxWI2QnR9eCTKhXxzf14hU84je
	 N+JpKRo+a0oicmFeUKKwwz4iX2O6XyxioE4dHQsEeOOxIaw/+eoZJNYSX8UUN67rx00+r
	 AWtswMASgt4g7TjcJQQo+AikOxLZRJtGHw4kjblNFzqqw3l7tJGzVcHnCivRIPsP2HVhj
	 fm4KHPdSDFR7GbJ06lUcpnLZu2XlMKvNN/aOWvQpQlSJAEeRtDKbPf3dRqD1bls8YCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4usJEXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BF48A606A31A
	for <syzbot@lists.linux.dev>; Sat, 12 Dec 2026 06:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4usJEXl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 854B11F01562;
	Sat, 12 Dec 2026 06:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055579;
	bh=Nv+HYXSryrIV50KQDGlCaFvJaXFq0M3kxiFnzX4pHDc=;
	h=From:To:Cc:Subject:Date;
	b=I4usJEXlQmqvaaKD/aHRrizE2xOqyKkziPLsbFuKMjX5FLGkqI27uU3qchrGnD4DT
	 EQuK2R9w8ebCFa6rBdN9bm4uAv1F5GnkkZh8iucwHGpog3OiaEgINcrpimsr3rQ4aR
	 pho9u9q79OPiwJcBVvuu2nd7A1ULS3AZTPMFJnxUyz+VWXmerzTAm0a9kZRI1mLxlB
	 7e9HpzCpfcfnemPcZURffVb2wRcQ76S2adbGFTjooNSG3zVicjcPVUHFdiSX4Bur6e
	 UAIy/MTUAp8fJKsu9Ma7VVjdDwdpinm7aYJKnawWeyBsXH2W9y/lOyiwZrb8xUZ1Vb
	 fAZJ/Ce17KD9Q==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: dvb-core: fix dangling feed->ts pointer on start failure
Message-ID: <68d8016f-dcd8-432d-a29f-c377ef0d5d2c@mail.kernel.org>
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
Date: Sat, 12 Dec 2026 06:06:19 +0000 (UTC)

In dvb_dmxdev_start_feed(), allocate_ts_feed() previously wrote the
allocated TS feed directly into feed->ts before tsfeed->set() and
tsfeed->start_filtering() were called. If either call failed,
release_ts_feed() marked the demux feed slot as DMX_STATE_FREE without
clearing feed->ts. In addition, dvbdmx_allocate_ts_feed() assigned *ts_feed
before calling dvb_dmx_filter_alloc(), leaving *ts_feed pointing to a freed
slot if filter allocation failed, and dvb_dmxdev_filter_start() called
dvb_dmxdev_filter_stop() on error, which returned immediately because
filter->state was still DMXDEV_STATE_SET.

As a result, a failed PES filter start left a dangling feed->ts pointer on
filter->feed.ts while the underlying dvb_demux_feed and dvb_demux_filter
could be reallocated to another filter, such as a section filter. A
subsequent DMX_REMOVE_PID ioctl on the PES filter saw filter->state >=
DMXDEV_STATE_SET and feed->ts != NULL, causing dvb_dmxdev_remove_pid() to
invoke stop_filtering() and release_ts_feed() on the active section feed.
Once that slot was reused again, closing the filters triggered a double
release and a NULL-pointer dereference (stack segment fault under KASAN) in
dmx_section_feed_release_filter().

Move dvb_dmx_filter_alloc() in dvbdmx_allocate_ts_feed() before modifying
feed fields or writing *ts_feed so an allocation failure leaves *ts_feed
untouched. Stage the TS feed in a local variable in dvb_dmxdev_start_feed()
and assign feed->ts only after allocation, set(), and start_filtering() all
succeed. Finally, on a DMXDEV_TYPE_PES failure in
dvb_dmxdev_filter_start(), unwind previously started feeds in reverse
order, stopping, releasing, and clearing feed->ts on each instead of
calling dvb_dmxdev_filter_stop().

Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0529a977539b72cc00f1
Link: https://syzkaller.appspot.com/ai_job?id=4e7d24c3-7051-4d0b-8dd3-da64dc6115ca
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Andreas Oberritter" <obi@linuxtv.org>
Cc: "Hans Verkuil" <hverkuil@kernel.org>
Cc: "Rituparna Warwatkar" <rwarwatkar@gmail.com>

---
diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
index 6a825d9ba..26afa7902 100644
--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -622,7 +622,7 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
 	int ret;
 	int ts_type;
 	enum dmx_ts_pes ts_pes;
-	struct dmx_ts_feed *tsfeed;
+	struct dmx_ts_feed *tsfeed = NULL;
 
 	feed->ts = NULL;
 	otype = para->output;
@@ -641,12 +641,11 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
 	else if (otype == DMX_OUT_TAP)
 		ts_type |= TS_PACKET | TS_DEMUX | TS_PAYLOAD_ONLY;
 
-	ret = dmxdev->demux->allocate_ts_feed(dmxdev->demux, &feed->ts,
+	ret = dmxdev->demux->allocate_ts_feed(dmxdev->demux, &tsfeed,
 					      dvb_dmxdev_ts_callback);
 	if (ret < 0)
 		return ret;
 
-	tsfeed = feed->ts;
 	tsfeed->priv = filter;
 
 	ret = tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
@@ -661,6 +660,7 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
 		return ret;
 	}
 
+	feed->ts = tsfeed;
 	return 0;
 }
 
@@ -768,7 +768,14 @@ static int dvb_dmxdev_filter_start(struct dmxdev_filter *filter)
 		list_for_each_entry(feed, &filter->feed.ts, next) {
 			ret = dvb_dmxdev_start_feed(dmxdev, filter, feed);
 			if (ret < 0) {
-				dvb_dmxdev_filter_stop(filter);
+				list_for_each_entry_continue_reverse(feed,
+								     &filter->feed.ts,
+								     next) {
+					feed->ts->stop_filtering(feed->ts);
+					dmxdev->demux->release_ts_feed(dmxdev->demux,
+								       feed->ts);
+					feed->ts = NULL;
+				}
 				return ret;
 			}
 		}
diff --git a/drivers/media/dvb-core/dvb_demux.c b/drivers/media/dvb-core/dvb_demux.c
index 290fc7961..4c7d6f9a2 100644
--- a/drivers/media/dvb-core/dvb_demux.c
+++ b/drivers/media/dvb-core/dvb_demux.c
@@ -804,6 +804,13 @@ static int dvbdmx_allocate_ts_feed(struct dmx_demux *dmx,
 		return -EBUSY;
 	}
 
+	feed->filter = dvb_dmx_filter_alloc(demux);
+	if (!feed->filter) {
+		feed->state = DMX_STATE_FREE;
+		mutex_unlock(&demux->mutex);
+		return -EBUSY;
+	}
+
 	feed->type = DMX_TYPE_TS;
 	feed->cb.ts = callback;
 	feed->demux = demux;
@@ -819,13 +826,6 @@ static int dvbdmx_allocate_ts_feed(struct dmx_demux *dmx,
 	(*ts_feed)->stop_filtering = dmx_ts_feed_stop_filtering;
 	(*ts_feed)->set = dmx_ts_feed_set;
 
-	feed->filter = dvb_dmx_filter_alloc(demux);
-	if (!feed->filter) {
-		feed->state = DMX_STATE_FREE;
-		mutex_unlock(&demux->mutex);
-		return -EBUSY;
-	}
-
 	feed->filter->type = DMX_TYPE_TS;
 	feed->filter->feed = feed;
 	feed->filter->state = DMX_STATE_READY;


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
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
