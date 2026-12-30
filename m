Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609905;
	b=g0KPb7Nud4nc5yFZNpbqOhhqRJRzasxsrImiYNJU3296we2G/1KC68PBig9IpDrkgUZA
	 qUbs2BRU9Eg5rsHPEcsa1slrFm7D05rcUiufk1Ke6qGziz4UyWxb1f8XxRE2ORoIiPDJz
	 bvpVxUPtifGEmdm/EDODq/BtDW7g2iOFV5JhYIKSXO3EmxkEiA2qAhhWSOilH5cBMuqgm
	 iHz6nw6fSFWBWNfZrb9lNnxj7RUs2JDbmIGRXW/jj2VC78BjqsVMfuMtE+06G6xHjglT9
	 sSgZnyBK/VRAdeiGs0pv7/GeI3iz5kL2MRHHMfKFYgjnrzRZmBlNr7CcmFJNC6kE51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=9Szz6e/w1NxcNyJvhTLkZzihExBtM00zS0T/8zRtQ/g=;
	b=Xl9nf03vcFXaerEX72XmXm1So/koMCku3BKTdfu6MHS27Qf3xNiQMV2kvlJx8j8DgXcW
	 nW88AQXYcXa4xZgzzrbs21aCZc1XCiyD9zK1LvZn6Drseg91t+6hskgx5P9fN3Zz+UPsh
	 d76Y+fl+GbXQzGXpNwCq22JgFI6flcu0pWebwXB4QvEpAAVEnCy2M5XPxd0KM3yqfjLqV
	 8Rh8To5fhE7q6Q2X0c1E9lX8mGh0DqKZ7eY81rVkRvBkBckaxk6+nwF74JlUi2MWHEDb9
	 upaMZTl09roQFG68OvK+0wfpA07smaIv/x0TIvL1qVlsfE1PjRfXNx703tMwoApMC1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsD3zjSs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1D6DC606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 05:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsD3zjSs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8F3E01F000D9;
	Wed, 30 Dec 2026 05:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798609904;
	bh=9Szz6e/w1NxcNyJvhTLkZzihExBtM00zS0T/8zRtQ/g=;
	h=From:To:Cc:Subject:Date;
	b=LsD3zjSseGm+EjauGloEyydaR7ekihxHywJZ99WLxMBLM20rixjWxQPkdeuOu3wda
	 BvvxU1JckZ2bmqyTegqmeEY+t9rXqquAgtHW+c9kYZasRsTgqguFiphpeU1WkWyQ5v
	 acebnd64xf6M1HpdHIWhSrO9O8u0A8nascAfGB1qrmUURw7P+TMCMeD1vKGKFmWTnI
	 mRCzSL0zNzHBLGaZDBRWvJ44o6Pk2Yq1JyY4B92JzBmBz7bexL2gyjFhtYu+CZLfjY
	 U7nFuewPHujFRlulM5e6DT02KjTK2BBM5jakGa0pq/s21t2Kkc3IC9r9gwpTpO4lLX
	 kPvxbaw32s9PA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] greybus: svc watchdog: zero-initialize struct gb_svc_watchdog
Message-ID: <ff14520d-640f-4cab-81b0-807e4ee65827@mail.kernel.org>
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
Date: Wed, 30 Dec 2026 05:51:44 +0000 (UTC)

In gb_svc_watchdog_create(), struct gb_svc_watchdog is allocated with
kmalloc_obj(), which does not zero-initialize the memory. Only
pm_notifier.notifier_call is set on the embedded struct notifier_block
before passing it to register_pm_notifier(), leaving pm_notifier.priority
uninitialized. When notifier_chain_register() traverses the non-empty PM
notifier list to find the insertion point, comparing n->priority against
existing entries reads uninitialized slab memory, triggering a KMSAN
uninit-value report and inserting the notifier at an arbitrary priority
order.

Allocate watchdog with kzalloc_obj() instead of kmalloc_obj() in
gb_svc_watchdog_create() so that the entire struct gb_svc_watchdog,
including pm_notifier.priority (0, the default notifier priority) and
pm_notifier.next (NULL), is zero-initialized.

The existing watchdog->enabled = false assignment is left unchanged to keep
the fix minimal. Note that this patch relies on kzalloc_obj() with its
default GFP_KERNEL argument; when backporting to kernels prior to the
alloc_obj conversion, switch the corresponding kmalloc() call to kzalloc()
instead.

Fixes: 192c70dcf6c6 ("greybus: svc watchdog: Disable watchdog upon entering suspend")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+31934356515f5c9788c5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=31934356515f5c9788c5
Link: https://syzkaller.appspot.com/ai_job?id=d208a11c-9c4a-44f6-9fac-fd56fa31068a
To: "Alex Elder" <elder@kernel.org>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: <greybus-dev@lists.linaro.org>
To: "Johan Hovold" <johan@kernel.org>
To: "David Lin" <dtwlin@google.com>

---
diff --git a/drivers/greybus/svc_watchdog.c b/drivers/greybus/svc_watchdog.c
index b318eb34b..f8cde50ee 100644
--- a/drivers/greybus/svc_watchdog.c
+++ b/drivers/greybus/svc_watchdog.c
@@ -113,7 +113,7 @@ int gb_svc_watchdog_create(struct gb_svc *svc)
 	if (svc->watchdog)
 		return 0;
 
-	watchdog = kmalloc_obj(*watchdog);
+	watchdog = kzalloc_obj(*watchdog);
 	if (!watchdog)
 		return -ENOMEM;
 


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
