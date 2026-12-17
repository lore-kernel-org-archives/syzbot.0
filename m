Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503801;
	b=JsBawGHe5IQPnsWekovKteH3JLzKc0ziNDSaATwXdE35ak4LTaTlzDV17gaOWDJXF7i3
	 /tvwD5Rvu1Vi3Fq1XbwKji/QZo3O10kyh7hSB4QMEC11Z+H9xvGlQaV0c1ksqshjnrQ+m
	 hMngp50JJu+QUrjNbYL6xHj3wLxfvt7LPmLJR23ITJC2A2NTOMnMyd3Dy2JWTd2AwkRYz
	 nnrdDbs8voDOysNIZ6t1aPl75JL2z+rPn0wktoJ59r2gsbQ3c66nqv79LguH+WIuZhSjH
	 OZl8IphXzCSrCfI6zNMBONqH48Bowg2gTTAvJpR9cknk98fchHWtPPFmqbf2lMrNIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=kLosyVbNjYOkAovvPBAgv9t+exC4bK8l3Vr2KU5ZNSQ=;
	b=DKIQJXvomHGKaFlJk3D5KtvA2NfxSLx1yMOqNYja9bOdjJ1u9Wt68Bfl8IUzfhHI47NS
	 5Vc5TB7Eh8L98JJ/M1UyM5cwGY8yy+VRp3nGzj7Bzfuvl5E4tnIulZw5tC2Uaw9hAWDs/
	 HQxRRltiyc8sTOp7gG/PZW0dwHALuSmCaCmxJzNB+ms92Qy2Y68RyjxaM2F6ARWVgAatS
	 Zbo8X8+ccIvOT5TLjshMJfnN7hB2U2tbiYVoF85vcO/bYn+3P3BGQ1S0uz2lgs62CoANU
	 0vBidUaYXJNIIegGPENEtTAnxh5S5i+t7qqIZ44yEf3ggRNW2Gcq9MdScfSqExHPT+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9Te2u7S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3C066606A31D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 10:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9Te2u7S
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B40641F01564;
	Thu, 17 Dec 2026 10:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503800;
	bh=kLosyVbNjYOkAovvPBAgv9t+exC4bK8l3Vr2KU5ZNSQ=;
	h=From:To:Cc:Subject:Date;
	b=j9Te2u7SCQNoXrkTCCoaIi20NRiDZ3jKyVIRmvg8orf8S49cHn0vdmV+xKIINJDdb
	 VYl6Esw7sRF1O9EX0RoqWuosjd9hvpRSvrBgwNR4tHYRD2tXMM/ve5c91iuAxJ5u4X
	 inYQhcKQOvmFLXKG83xNMz8EuBDmjWTx4a48Q7ZZ2K6g7IMGXeAesqPphUmpqtin5G
	 3GAq1QnoF65gIULXtIAZ+8OgIy7Fvbxi/60gmJn/9ngqN51AeJPWvsf3avS8An0pCx
	 /7lv+V3bHztZfUDXt+8Gec4hv/GbvrpjhZLgdKENQrpvpuVWf8yg/JWWX56I0XlEUp
	 krL/ysW0mOobQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: krystianmkaniewski@gmail.com, nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v2] media: dvb-core: fix dangling feed->ts pointer on start failure
Message-ID: <bd455dc5-39e7-4107-811e-afb2d9215112@mail.kernel.org>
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
Date: Thu, 17 Dec 2026 10:36:40 +0000 (UTC)

In dvb_dmxdev_start_feed(), allocate_ts_feed() writes the allocated TS feed
directly into feed->ts before tsfeed->set() and tsfeed->start_filtering()
are called. tsfeed->set() can fail not only for a PID above DMX_MAX_PID,
but also for a valid PID when another feed already holds the decoder slot
of the requested PES type. When set() or start_filtering() fails,
release_ts_feed() marks the demux feed slot as DMX_STATE_FREE without
clearing feed->ts, and dvb_dmxdev_filter_stop() returns immediately because
filter->state is still DMXDEV_STATE_SET.

As a result, a failed PES filter start leaves a dangling feed->ts pointer
on the filter. The released feed slot is handed out again, for example as
the section feed of another open file. A subsequent DMX_REMOVE_PID ioctl on
the first filter sees filter->state >= DMXDEV_STATE_SET and feed->ts !=
NULL, so dvb_dmxdev_remove_pid() stops and releases that active section
feed. Closing the files later then runs into an empty filter list and
triggers a NULL-pointer dereference (stack segment fault under KASAN) in
dmx_section_feed_release_filter().

Stage the allocated TS feed in a local tsfeed variable in
dvb_dmxdev_start_feed() and assign feed->ts only after allocate_ts_feed(),
set(), and start_filtering() all succeed. Also update
dvb_dmxdev_remove_pid() to delete and free the matching feed entry even
when feed->ts is NULL, so DMX_REMOVE_PID now also removes a PID of a filter
that is set up but not running.

Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0529a977539b72cc00f1
Link: https://syzkaller.appspot.com/ai_job?id=0d36254c-ea4d-454f-a4e3-0721940bb14e
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Andreas Oberritter" <obi@linuxtv.org>
Cc: "Hans Verkuil" <hverkuil@kernel.org>
Cc: "Rituparna Warwatkar" <rwarwatkar@gmail.com>

---
v2:
- Drop the dvbdmx_allocate_ts_feed() change in
drivers/media/dvb-core/dvb_demux.c
- Drop the dvb_dmxdev_filter_start() unwind change in
drivers/media/dvb-core/dmxdev.c
- Update dvb_dmxdev_remove_pid() to also delete and free matching feed
entries when feed->ts is NULL

v1:
https://lore.kernel.org/all/68d8016f-dcd8-432d-a29f-c377ef0d5d2c@mail.kernel.org/T/
---
diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
index 6a825d9ba..768afc615 100644
--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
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
 
@@ -924,10 +924,12 @@ static int dvb_dmxdev_remove_pid(struct dmxdev *dmxdev,
 		return -EINVAL;
 
 	list_for_each_entry_safe(feed, tmp, &filter->feed.ts, next) {
-		if ((feed->pid == pid) && (feed->ts != NULL)) {
-			feed->ts->stop_filtering(feed->ts);
-			filter->dev->demux->release_ts_feed(filter->dev->demux,
-							    feed->ts);
+		if (feed->pid == pid) {
+			if (feed->ts) {
+				feed->ts->stop_filtering(feed->ts);
+				filter->dev->demux->release_ts_feed(filter->dev->demux,
+								    feed->ts);
+			}
 			list_del(&feed->next);
 			kfree(feed);
 		}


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
