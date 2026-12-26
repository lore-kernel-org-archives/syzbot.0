Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264064;
	b=N/EmNqKY0GaxETJE4l6vR1ioMpUUui4YOZoEqUxiwPFam0ZHSpDtYBZQEl+CKYTuPWNp
	 4wSiMSt0QrPvQDU0vilBmUU9ocZkEmYuSuTjs2mxHfNmKvnBKKIBDwKueGjHT6Gwfdaic
	 IX7aT4+Pfr1vN6U0MuXsICr4jALz/WmEnwUExw0qVY9c+AT9pjvVwJ8Cb37flmxweAFBz
	 w5wCiO+mz0qyLkUrviSK+jkwiwdDR1RDd7TIupwVUxFPJe6n8cLRHtMybONrIAMEk0V6Z
	 U985UkeZMR849DdPBM64pY3QLd1UwTYmtx2TG6vkll42qT/i5wovpviAXpLV5K1p2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=1XTsCseg7C8ul8Vxx6vdfDFbr/9fDM//THHWJ3mb0ro=;
	b=MNfjmIQ2EsjYFecjEQrBS24EtVwPWMzfSAC3C6fn9EmKKehFBsDFsr8BAY74A3nko2eg
	 ZS7W8Z7UmhZij8xbBX8la8p0e/phea9B7wewlLHCIL6xUOOexEflVvJsB64mKHR53mXpt
	 MpVPbAKtW0nja/+C6M4pZATH8acsARJsL8IS5VthYV5PYy463ODWgdHmRv72p0ahNwFcD
	 7qGm2dyMjfMyI92O3eXiotYtCv/KIsSheoF6XptaR4z3Crf91jGcZty28SnNidXuzYRxC
	 OQlGkM6/IVecyVZ2/huOeKwkXJ1D5ipfHFYXuAW/vTkdFMwnOKBAsPKVal3izihH/ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AubWHw4j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8E14A606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 05:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AubWHw4j
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3B2C91F000D9;
	Sat, 26 Dec 2026 05:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798264064;
	bh=1XTsCseg7C8ul8Vxx6vdfDFbr/9fDM//THHWJ3mb0ro=;
	h=From:To:Cc:Subject:Date;
	b=AubWHw4jJUipx9exsZWYRyWNAUbHH6wo8cw/6nWcOEx5VmrAzYVRS+iO+nuMhdSOj
	 gTgowTO4IIaPjldDDhcuhHd9CErGWcDnb7rwPVsuzA+sNc9rR2OYcBv0zYsO0o7M/o
	 MIy4rsRSa7gc2AduQVkLdOLteDDIlfZ+GsXIHNmvnYIHqx+fAkNGsxRq5wrspR3ux3
	 ADrpXLg0qBnxgB4z8P8/eGF+5ddtuMRZHWmZIV4YPU69c5PAkK8MVJxAaWrDdeAHZ0
	 s8YUIaeJTwMlTrv5Niyh54zPtrtMl6oUCocWuMkdYa6X0gatnLHWMEqmNckkvmonO6
	 3mIZEaW4BUKRA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] f2fs: initialize io_sleep_time in get_lock_elapsed_time()
Message-ID: <35e9d2ab-ed29-4b49-80e6-09ad44fb25c8@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 05:47:44 +0000 (UTC)

When CONFIG_TASK_DELAY_ACCT is enabled, get_lock_elapsed_time() only
assigns ts->io_sleep_time if current->delays is non-NULL. However, per-task
delay accounting is disabled by default at runtime (delayacct_on is 0), and
allocation in __delayacct_tsk_init() can also fail, leaving current->delays
NULL. Because callers pass uninitialized stack-allocated struct
f2fs_lock_context instances (such as lc in __f2fs_build_free_nids()) to
trace_lock_elapsed_time_start() and trace_lock_elapsed_time_end() declares
tts uninitialized on the stack, both lc->ts.io_sleep_time and
tts.io_sleep_time remain uninitialized. When the f2fs_lock_elapsed_time
tracepoint is enabled and lock hold time exceeds max_lock_elapsed_time,
trace_lock_elapsed_time_end() reads those uninitialized fields to compute
io_sleep_time and other_time and passes them to
trace_f2fs_lock_elapsed_time(), triggering a KMSAN uninit-value report and
recording uninitialized stack-derived values in the trace event.

Initialize ts->io_sleep_time to 0 in get_lock_elapsed_time() when
current->delays is NULL. Since get_lock_elapsed_time() is the only function
that populates struct f2fs_time_stat, this ensures io_sleep_time is always
initialized for both lc->ts and tts without changing callers across f2fs.
When current->delays is NULL, io_sleep_time is reported as 0 and any
unmeasured time is accounted in other_time.

Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs
rwsemphore")

Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs rwsemphore")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=026667137bdee0b9e030
Link: https://syzkaller.appspot.com/ai_job?id=a2ed6505-a23e-4481-8d57-70bceb44fe73
To: "Chao Yu" <chao@kernel.org>
To: "Jaegeuk Kim" <jaegeuk@kernel.org>
To: <linux-f2fs-devel@lists.sourceforge.net>

---
diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 5c5b45d3c..83909116b 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -34,8 +34,7 @@ static inline void get_lock_elapsed_time(struct f2fs_time_stat *ts)
 	ts->runnable_time = current->sched_info.run_delay;
 #endif
 #ifdef CONFIG_TASK_DELAY_ACCT
-	if (current->delays)
-		ts->io_sleep_time = current->delays->blkio_delay;
+	ts->io_sleep_time = current->delays ? current->delays->blkio_delay : 0;
 #endif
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
