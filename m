Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450485;
	b=iIZ8UJmdZ7Qu8d6ymOxNkEuRda+EsqH8L2wENRQ4y6p/DFw5yZ/+2PMBR9EaDM3qTIIL
	 0y9UMNr0L1VoAJ9CUllgNPJqj4TdrOtTH2IOtnqNuay78yE5eOf9TmlZcZjWv4o/y5ir8
	 XMBfdVMej/F5YYz/MuK8pEVxxvd8JYp1aVVEh8InhePeJQeKuuOn6JMdf3HLfN949ynvo
	 oYwr+zOtlwyO65WKbidHEJWywxdes3xnR6TgVErVBz4tuG+5plkJ2ciG2YYKnSb34tyEu
	 NbySqhvmdNr4U+O45E7YXbP8ROj1bWuGaG5+UD6QMC80PPj6E+KRKAUNg+M6+Fe4G1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=1cFPrJdf7bSN687nOcuziCLSXGVIcUQaylA3DGX6Awo=;
	b=AUJJQKofdt/r87H+n4j+bSzG5VsvGy5cVnHcPXYYO5uol2lEPXtaOSkYvCfveVQOAhm5
	 7QczL2zhhb5V2xEo9bfcbfJZo55HaJpQkNobHSXidjQjZ9uSEtgvB21AyTpAZ09Ss22XV
	 nBfqGF+aCYBqn+95LD/V+2RQiySHs9icUcSsQ/+BQXw/I8Vnfa2WOHlYVaigz/bFNYH3P
	 Q/FDGO80PgxzCoeozwPvV/A2tMLyf59qFOJaU8+oKsZYxhaik73VHCxJkdWi/lfWtmr9u
	 ix3Iearfun2TAdkeaDu30+wC9xr4CMtb991nC3yPPKLNuoR3Dmc3e5++2++haSL71Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUyQiaYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 03D3C606A31F;
	Mon, 28 Dec 2026 09:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUyQiaYT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3FC7A1F000DA;
	Mon, 28 Dec 2026 09:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798450484;
	bh=1cFPrJdf7bSN687nOcuziCLSXGVIcUQaylA3DGX6Awo=;
	h=From:To:Cc:Subject:Date;
	b=jUyQiaYT9LLMhGkvULVvhrrCPMwwpFA6rjQykIfUAuC6ArjyP4Y6itK85V+KKdZgR
	 oPx5fAKt+Z+mLsjYvfDfwXYDdo9WoaWmgA8eZoSI/IAiw2rBwfjYVz8mV9v5Z4bQNY
	 zpfKld/FsTiSklGz2CpzivX/1X8FqAz2JNnhKMAkt79H4sdMylCG2j58Ne3kehyTu1
	 e0OSHkWTSKraRlWdMRQ7COfgSdX7NlqcRjluTxSE4SVj1g5dIWbzgYG3/uPrhZTHDT
	 ziys3NoJrBRC16Iy4y+p+SNTwsFSW95tgZOf6oGM5fZWsgaFxlkntMi9EoaB1RMv65
	 U0GVrA8sLFKbQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Krystian Kaniewski <krystianmkaniewski@gmail.com>, <linux-media@vger.kernel.org>, "Mauro Carvalho Chehab" <mchehab@kernel.org>, "Andreas Oberritter" <obi@linuxtv.org>
Cc: hverkuil@kernel.org, nogikh@google.com, rwarwatkar@gmail.com, syzbot@lists.linux.dev
Subject: [PATCH] media: dvb-core: fix dangling feed->ts pointer on start failure
Message-ID: <ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org>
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
Date: Mon, 28 Dec 2026 09:34:44 +0000 (UTC)

From: Krystian Kaniewski <krystianmkaniewski@gmail.com>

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
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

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
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
