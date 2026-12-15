Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299605;
	b=gELy96DKkKddao/no6WzcW8KJ9yioZs5yc1xNWIRdJh8hdsu8klbqgcm8gJ0Arc4vH4k
	 rzDVGQmvdm0NhwhGvPNCjKSWoq9iW7tD9toop4iKqmfOQOZP+zqA+M/FdLGa82IRo5FBh
	 WRMTPMhyHqsbN6x43csjlPPQALezMmF8Q5qixtf6kWIB27GtOf0qhokrw0RzI6XW5YcyX
	 d8lFg/athJm3hcNnkvNgNW2Mu81wJ5oxFZcdmMaSYffP6WPOhhrTw17rE2xMis6P/clUi
	 4rn00OxGXen1Qi25MXDcwIsacvMFRV4ojWt5Ysvvu+lEE/OcOaJJUoeOCkp0DdwJSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=mfMCjGsyHhBon8+7Qm2T0vIvUhfqIvccdT8UCNqF89s=;
	b=lU99jpj9f2pT7ctBrbgKgFGLbMklWIkz+/hIedXBG2bOpCMGieJocIZoTR6ePbgndxWX
	 1qQGQ6VNj3QAJqZxNv2BSDt5i6M1uZRpvLCLUtRfnYNNYIsJQl9HrfSg/39ycA1KgeMYb
	 vMSe1DDjKU/AJFo7jN+c1pSA9NpwM5l2SBwCuCPyFxxZIaSt3iZz/7IC8QZkrg4q9j+31
	 N9yyKX+tc6Y0nZo3jc1T6XLG5Yyb90HrjRavw/C5ETrcfoEFg3U3b8UrkzClSVyTifP8n
	 nHmbxiXkALXQ537nfsuYnDI211cNTcVBRkobl7YUwTmaU6WErXetrPxxbAhqnYltJQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lw36+IDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 47127606A32D
	for <syzbot@lists.linux.dev>; Tue, 15 Dec 2026 01:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lw36+IDa
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 109E41F01565;
	Tue, 15 Dec 2026 01:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299605;
	bh=mfMCjGsyHhBon8+7Qm2T0vIvUhfqIvccdT8UCNqF89s=;
	h=From:To:Cc:Subject:Date;
	b=Lw36+IDapGEwLbQWsXdJk2WiWsBw2biSYLVtSTz5StW3rGtieNVDhOLSZeFiNEhwZ
	 z/IYkW+3rYVYnHpfmgzXC9emLE6DPk8hfnFIBlVxuC+j/k/Y98gBZ35HfqC52fTpdV
	 NPM9OjKjVkzxOp8SNWrwivFoZbV0ODEuq+q3j7cPNtw4ymFnYzXNMA+MvbEnysrKi+
	 okv2cD1LzfrmY6+5ntLHrB4sPjG9+lvITNDvZKe+IsneNmfCM1wgC5Miog0Vdxq4qh
	 K3JxhRTSA/V0RdlVIKGF1xv5oMGv4/HxhV1ogUtGh7jSIBpejd2daA0lNwMJP+Xvla
	 /pFHGQcLMbYaw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] block: handle elevator_change_done() error in elv_update_nr_hw_queues()
Message-ID: <a3e72f50-8ffe-464a-9413-77bcc703a7f5@mail.kernel.org>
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
Date: Tue, 15 Dec 2026 01:53:25 +0000 (UTC)

When updating the number of hardware queues in
blk_mq_update_nr_hw_queues(), elv_update_nr_hw_queues() reattaches the
previous I/O scheduler via elevator_switch() and then calls
elevator_change_done() outside the queue freeze and q->elevator_lock.
Inside elevator_change_done(), elv_register_queue() calls kobject_add() to
expose the iosched sysfs directory, which can legitimately fail with
-ENOMEM under memory pressure. Because elv_update_nr_hw_queues() wrapped
elevator_change_done() in WARN_ON_ONCE(), a kobject registration failure
triggers a kernel WARNING at block/elevator.c:716 even though
elevator_change_done() already cleans up and falls back to the "none"
scheduler via elv_exit_and_release().

Remove WARN_ON_ONCE() around elevator_change_done() in
elv_update_nr_hw_queues(), since WARN_ON_ONCE() must not be used for
conditions that can legitimately happen such as memory allocation failures.
Instead, check the return value and log a pr_warn() message noting the
fallback to "none", matching the error handling in elevator_switch().

When elv_register_queue() fails, elv_exit_and_release() already freezes the
queue, tears down the scheduler under q->elevator_lock, frees ctx->res, and
drops the kobject reference while leaving ctx->new non-NULL so the trailing
!ctx->new check in elv_update_nr_hw_queues() does not double-free ctx->res.
Because elv_update_nr_hw_queues() returns void and "none" is a valid
fallback state, no further error propagation is needed.

Fixes: 559dc11143eb ("block: move elv_register[unregister]_queue out of elevator_lock")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+a0900e0475c9cda4d4ed@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a0900e0475c9cda4d4ed
Link: https://syzkaller.appspot.com/ai_job?id=cf789d60-e4e0-4fa6-a07d-339f74b1a51c
To: "Jens Axboe" <axboe@kernel.dk>
To: <linux-block@vger.kernel.org>
To: "Ming Lei" <ming.lei@redhat.com>

---
diff --git a/block/elevator.c b/block/elevator.c
index 66edf1a57..01efd333f 100644
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -712,8 +712,12 @@ void elv_update_nr_hw_queues(struct request_queue *q,
 		mutex_unlock(&q->elevator_lock);
 	}
 	blk_mq_unfreeze_queue_nomemrestore(q);
-	if (!ret)
-		WARN_ON_ONCE(elevator_change_done(q, ctx));
+	if (!ret) {
+		ret = elevator_change_done(q, ctx);
+		if (ret)
+			pr_warn("elv: switch to \"%s\" failed (%d), falling back to \"none\"\n",
+				ctx->name, ret);
+	}
 
 	/*
 	 * Free sched resource if it's allocated but we couldn't switch elevator.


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
