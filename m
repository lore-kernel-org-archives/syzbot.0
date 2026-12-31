Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718660;
	b=yj2vuHigZsk1V8htLWJB59gha8GJeBMd5dLN9zr99alD367XkCxvMoQf5HwxA3qnjgci
	 Pm+EFaxQhsUa28PDe6qzdKKNgUPuQDodwyM5Dq5Zo9bq33267zrwPesm0DotS5WD47kKz
	 OAeyWiZM+elkamtdcSrO83l4n/WVyVqZfc/PX1xA+vTe88kxYs/1KvG4GjMgLkCcTUkft
	 /uLCYSMITN5Vgaa4paDSBlL22AGYJPQ1UBzxDbeAyU0mFQrEG6DWVYgb4EynNw4SxASQQ
	 D2M7J45PvPUG6hC4zx72g6dDjTpCAl3kjFj7P/Nrq57t8YmUmoS1FsTfYAm4JYVnJQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hESr1DGD9gYLVKsWHLgmmwmjp0+tdaOiv9wrhQbqy/Y=;
	b=SiUSOGGeuk+goNVyJwEr3O6fcSm8qMMIs0he4xBhz7O/drW+FdexSAR7B/GB7/MZpEK8
	 m+SdcsCjzAm3N9yHOMj2czlpHCLBGzr/CUNRwyGZVkZxbh+lLOmkHsXMG7vVRa8NGwL35
	 7agyczmAS+EsCbKCHYXfRblAW9ETA58jPubRPBm1YSwHhZe4SnjJrSy8zzkB/rUOjbNII
	 ySpLKoGI+tRV2StL/lI7V+goa4yrLbAEJuyQGsL/DnrPGOCgmbb9zhXxpi5lrzuWqzKy5
	 gNJeNJX7xeVW46dVziZISmoQNmCjPcVpPe17PkXbFbriSDhCXLLNB+APFEULFPi7OTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRQ45SOJ;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D01606A684
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 12:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D01606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRQ45SOJ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so10437992a12.1
        for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 04:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798718659; x=1799323459; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hESr1DGD9gYLVKsWHLgmmwmjp0+tdaOiv9wrhQbqy/Y=;
        b=jRQ45SOJJsSSo4pSkyYZPFvSgU8845VTOxwISn01K13QcketWjr5ro0MW7TDbQNQcr
         3TRhMm6pJBLI3nSaL5CCXybCT1vDvdbraUJJ+vZ8AY0gG7Ik4kjd8IAZU1lYY2ROde3D
         Kc0EeKVFiXgJlhrX8Kkb74kJWsExBgEl+1kKRCXS2eSHpvUqFeeyNNdXfzqSpowwbiN7
         0QpL6EvSY/BBrQmuCk3Q6SdrwSGZ42g7vl4HQwmbaAfo3TR/+NnieL0IbMghcgHn/xCW
         //hmoOd3FZfSEUZ2LOVXf71m75HM+9q/PapzDdljiDS6i8c6EiC7KznyN0kHrn2JgckR
         BTnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798718659; x=1799323459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hESr1DGD9gYLVKsWHLgmmwmjp0+tdaOiv9wrhQbqy/Y=;
        b=OI3pSovMIWcDar5Kh0FkJpjT6ZehnDRcUjFTPmEWAFXxSGiLv26uOuydQA07EgTXxn
         BUkCCWR0KF3hnOejB+JUYNAyksC56pGcYNe21Z80hVNdt9FjOMd9bjh/tayw/F/bxkV+
         1PhvIT596Vy+W+h/XEHiIRduAIK4GihVgZwEK/55iFZcOr5jfQ3i36TJKwTCjaeBKLp0
         Fufxaw7Od3tMyxFVvELy+bMdgepQZ+CFM6+EWOIncAIA7KfH5LmIqpvP1wNxItt7Pp+f
         f/XBbFPTKVLafoiZ7DB5OC3tYfdaERHA+mzQNXfl0Pv9jRRU30zuJGHbSo3qla78PW1B
         xj3Q==
X-Forwarded-Encrypted: i=1; AL+hErESXAWBGWN19LUem35V51Awl0wvFktwTTFKqPnbJg4ADv4LRsWDaRyBxOpmBMW+H5qvtz1CeTw=@lists.linux.dev
X-Gm-Message-State: AB4q+uFvFVGK2xWWm5LpuU193s/OTdV0QCJEqhiV0ptkDJO5d3z49AMG
	HdAjMkV755NgQYGQKWC1t6ScMmXpZEuZPkDB05/gox+zJFw+wHv+Ko6h
X-Gm-Gg: AZFdTZdN197y+HNEz2Bia4oxzcib1oV+D/Uxg/A8Fy9nSG80CXIp7lc5R+6PZ9w4bXV
	llC16OQc+ENAeCM9YDwHne7iuPDfpqmI/khfwtlxLfyIXahzWjqa29Hoi84FjArRo8+SeDtBbzx
	JbvayCJdFCnlG9LjRaCReKd7S9bumTHqboHZL3tegxXkqC1OHX0eiy7WYAWcYq65WabAcO7xDn7
	qO2PzMmcEDvBTn6Uct3YfGWU7t6mCPZn/e5hJjwUV4+Di6bzqSdCI8bhLUCRoxcOAQgoISRKzdJ
	4eR0wzBtUyjWH82Owu/AGZfxWiPxRowihDQhg0KPQLu6yDCQkAR+IB2/6b3MAtbNblyJ5RHyS5D
	FRUmrjuyrJLh12wQKUaD/tFOGQo/LwIUJaALX0xQXMBo3d7x0lJjnzVY/zh85AQHj9M/xru2O/U
	lW80cojJnOtbTg0IxrUDoCexUUBq1YusCxYj4f0bKKBjoEJlbsv/m9M4+oMET19DW/n+uIH8G4w
	k6bhvagkiEilSC2O/JzbTA8ONQ/Y7mwO5D+QlegAGOmKCarQUOhzBUsgcVlILpFVI5s0m5tpZm1
	mFqA8E4p63d40e90fCRkC32L63QuCtFEVlWn3tGO667QMCUVgOd18i2cNrYzAdz77+EUaNsyK0g
	t9oLCTWBGrONAQC06NllUVwKu2bgcxSgQeIR6nakms1IyHDLa++xWTV9OfNQBs/esKbpW4TanTA
	tS8/K+fQNtvxJDSg8Tu9sguo3BSS0B6Ms9K5gjGS2ppNa9XAzTANSoKF6xv5sGtLHyVQ8Dnxk9d
	sv1Q7U6rrqGFG4cZv0S5A==
X-Received: by 2002:a05:6402:42cc:b0:6dc:894c:396a with SMTP id 4fb4d7f45d1cf-6dc895b7ea8mr6366501a12.0.1798718658713;
        Thu, 31 Dec 2026 04:04:18 -0800 (PST)
Received: from Ubuntu.tail0f733b.ts.net (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm8104358a12.22.2026.12.31.04.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:04:18 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: linux-media@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Andreas Oberritter <obi@linuxtv.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	nogikh@google.com,
	Rituparna Warwatkar <rwarwatkar@gmail.com>,
	syzbot@kernel.org,
	syzbot@lists.linux.dev,
	syzkaller-bugs@googlegroups.com,
	media-ci@linuxtv.org,
	stable@vger.kernel.org,
	syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
Subject: [PATCH v2] media: dvb-core: fix dangling feed->ts pointer on start failure
Date: Thu, 31 Dec 2026 13:04:12 +0100
Message-ID: <20261231-dvb-core-feed-ts-v2@krystianmkaniewski.gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org>
References: <ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org>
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
Cc: stable@vger.kernel.org
Reported-by: syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0529a977539b72cc00f1
Link: https://syzkaller.appspot.com/ai_job?id=0d36254c-ea4d-454f-a4e3-0721940bb14e
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

---
Changes in v2:
- Add Cc: stable@vger.kernel.org.
- Remove the Assisted-by trailer flagged by Media CI.
- No code changes.

v1:
https://lore.kernel.org/all/ea90da6c-3b2d-41fe-b5f5-4716c4cec9c1@mail.kernel.org/
Media CI report:
https://lore.kernel.org/all/6b323799.a4980d0f.2954c9.f1ff@mx.google.com/

 drivers/media/dvb-core/dmxdev.c |   14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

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
