Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468741;
	b=m+XnD6AqFAA6BFAfENvuuZFYYXohD2bbcQWMY/MzqJBQoNz81lh0dOuLRoy/V9w8Nr5t
	 oQStPJzlP3lD07yI0JtDClk+aWAHDJ1DGrJLPVEe9GE/H0/W8gVmv7Yp4+swaAw5EcRlu
	 pcIqQkexv3dcVJ7YjuDlnvRkNOOW9C9fVYpPIpryn0ExUQnOgBAWa5cXJ/9aWMp33D+0c
	 dH90e/i50j2U0A7AFYujv4MHpV2SkYRDtPeYCgPvC+SjOLIf4+K9oulm1H+6/xzbphCvb
	 s8f07jaMC3JIfvTV2m6zc5zifUcqS68Iz5sfgeqlKeQfLyYdWC6X0OgN69HlcMTXknQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=8K9BzP7o5Odyb3bRDciYWrY960ToEA1/P6Sq16fGbHk=;
	b=0y6BqI1zlvUYtuQ2eqTC+8yZdJOUXUasgsGMbMVUn+YPTaMMEAURevIywU1540u+DwKz
	 RiBEJ8Pt5Zkp+TKFmZbEVKaK/zyF0EbH3BDtVu6KXsAlsPvKtx5gTYfxr1diz6MjK4+DN
	 VZEX5UwHf0Hxh6T+pH126wRWjWBWMljt52WefPwk0hVDwNiomkC9ebbPrztG3IRO7mIYv
	 rJJYemik9LpWS1hrzyOoPMWmRlW794nvews35Z/jXYvXs+jjrHW02C9lYA4UVe2t3Defj
	 3jfmQfbUoYCf1OL+oO6lSZV+uhJ6IAvkGrJL0DFjnjaZGHqOFi+oGiXXpvem1T8rwKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAW3x7Go;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A424B606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 14:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAW3x7Go
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 554041F000D9;
	Mon, 28 Dec 2026 14:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468741;
	bh=8K9BzP7o5Odyb3bRDciYWrY960ToEA1/P6Sq16fGbHk=;
	h=From:To:Cc:Subject:Date;
	b=BAW3x7Go1NdlrCIE4YnE9NNGF9gCFxyPRQgQT+hxKv8BHCj5kwQLvUGrGOpjZwrsF
	 xRZhHT4d/atv320gWDx8qXvRuF6fW28m9l2HJ+aLD5f1h0fsKnx1pDJmddDiXM1qyJ
	 EDIh9M91RQBNLYqH5xFGioRnVl6fqz62G5C4fb/+uHpvlcVoRrf5uyY9MHBNDjGa8P
	 TAFGN2KrvYaRZB6HKESX3tinEoU6lJkeUQnMBl3jgnFae8UHOmBSQtFgqvONsRGMkv
	 53k4ZgTYMvPuUgRVCurzELrDMr2Pr6ASlc9hMpwnbnjjw5LkZfc/KwHvVVrrmxq5fK
	 CmR2gK9OSiOZg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: krystianmkaniewski@gmail.com, nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v2] f2fs: initialize io_sleep_time in get_lock_elapsed_time()
Message-ID: <03110963-64b7-4e54-b4ad-bdb9630a9461@mail.kernel.org>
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
Date: Mon, 28 Dec 2026 14:39:01 +0000 (UTC)

When CONFIG_TASK_DELAY_ACCT is enabled, get_lock_elapsed_time() leaves
ts->io_sleep_time untouched if current->delays is NULL. This is the common
case because delay accounting is disabled by default at fork time, and
allocation in __delayacct_tsk_init() can also fail. As a result, both the
start sample (passed to the f2fs_down_*_trace() helpers in a
stack-allocated struct f2fs_lock_context) and the end sample (a stack-local
variable in trace_lock_elapsed_time_end()) can retain uninitialized stack
data. When the f2fs_lock_elapsed_time tracepoint is enabled and a lock is
held longer than max_lock_elapsed_time, computing the io_sleep and other
fields triggers a KMSAN uninit-value report in
trace_lock_elapsed_time_end().

Initialize ts->io_sleep_time to 0 in get_lock_elapsed_time() when
current->delays is NULL. Because get_lock_elapsed_time() is the sole writer
of struct f2fs_time_stat, this covers both samples without changing
callers, reporting 0 for io_sleep_time and matching kernels without
CONFIG_TASK_DELAY_ACCT.

Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs rwsemphore")
Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=026667137bdee0b9e030
Link: https://syzkaller.appspot.com/ai_job?id=717585ac-01c6-412a-8177-ee37bc982c6c
To: "Chao Yu" <chao@kernel.org>
To: "Jaegeuk Kim" <jaegeuk@kernel.org>
To: <linux-f2fs-devel@lists.sourceforge.net>

---
v2:
- Rewrote the commit description to be shorter and clearer, correcting the
reference to the f2fs_down_*_trace() helpers.
- Removed the duplicate, line-wrapped Fixes: tag from the commit
description body.

v1:
https://lore.kernel.org/all/35e9d2ab-ed29-4b49-80e6-09ad44fb25c8@mail.kernel.org/T/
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
