Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798428464;
	b=y+mSohKePQkrmKHlQUw36hSAx2Vs9oz8vMsKKQipxMgFzjPOj4w4LJvflZ77dEKXjVg/
	 F1uIMKc5ExLdW9rLnk/x8TFZeOJE1D4sK2AyL2JVDeSh2/8w3HZKUsOIw16+QQjG4L4Dv
	 WcB3QCdgKl7XHZNHChlpPQT80rOkozTYcXV3u9hu70YknohKv+90Hu8j8MVfuYZuKMaRx
	 JZe64/2zA2P1AdMCcX4lauxQ5j/JlIlQy1ae1fmUK7awbRERxNoonf+RmVIokItyEpnyY
	 MEn9Fe8xx7M9WjV+KCj0cQqLMoKiZy/H7x2Q3+qcbJpt9gnPUOTwYBYJGv6a1BUyvsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798428464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=r2JX9/EzkSmsRX62k/1QoI/aXRzjBhItELMgfw4kLo8=;
	b=pvTHd626MBajE0nZomgif4fwB8CzAyXZUD6uZvCouK7rqqPB1bR1VXrf5udrOzmvPr5u
	 0o0T4Zb1mn194FsRewH+tNOSTrXyZCj+8SswPvFy/Z1rk7L23pB62u79e0Y/Paq62CLBZ
	 UgzaUq39oLH3eFaDcqa+6tdl2DkNZl7bL+BOSFXd6854zCSnZQw8Xm+6ZSRUg9nIfvVcz
	 ix6eOmmM9yk+qe5Q3qSLj0CzxgCibGyXdizVSP8yZdVwV0pYFDmiqm4FKCejZWHKSNb5U
	 pq56eoV7L8CJ5UOQeIpNuHJvOawZfNju7Sidm/+YV5upxqqJ31Be+EkybraQCoVAQJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OP5FF9qV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A8DAB606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 03:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OP5FF9qV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2DDBE1F000DA;
	Mon, 28 Dec 2026 03:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798428464;
	bh=r2JX9/EzkSmsRX62k/1QoI/aXRzjBhItELMgfw4kLo8=;
	h=From:To:Cc:Subject:Date;
	b=OP5FF9qV1UtdFwbgDi8NsIZACyP1eXSap6wEoFq3VdLu2PNgKr4+Tv5gjqtwhKlpE
	 PyzUC2HZoyg/+0+Rm9ZoM3zu1DBNuovn7qeTDtqvNMEUTwZfWwqdN3NKB0zoJ2oyYp
	 vQ81L96HndXxQmYucFr/Vy2o+eAXxOcugwVB7K4H0IONmKI770VPoufoZk8M9u7wyM
	 gWi6fj38RZ6ri5uylP4EGhyqEWqcRDab/+jI7YTVhAftTcxGNW5mr+dCyzkYsRadj3
	 iDC6zdv4xlxluA65DnPFCHWHh9UNpevC5Me6Afhqa4fPmJfYKrvO36EjSSK1pZLPjG
	 s6tOHOuQ/HkgQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: em28xx: remove unmatched list_del of dev_next->devlist
Message-ID: <56ac4c24-d100-41eb-9c69-5ee98e59dc36@mail.kernel.org>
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
Date: Mon, 28 Dec 2026 03:27:44 +0000 (UTC)

Disconnecting a dual-TS device (has_dual_ts set) triggers a list_del
corruption crash ("list_del corruption, ...->next is NULL", kernel BUG at
lib/list_debug.c:53) in em28xx_close_extension() called from
em28xx_usb_disconnect(). When em28xx_duplicate_dev() copies the primary
struct em28xx into dev->dev_next with kmemdup(), dev->devlist is still
zeroed, so dev->dev_next->devlist has NULL next and prev pointers. Only the
primary dev->devlist is ever inserted into em28xx_devlist by
em28xx_init_extension(), while extension callbacks reach the secondary
device via dev->dev_next. Calling list_del(&dev->dev_next->devlist) on
disconnect therefore deletes an unlinked node and triggers a BUG.

Remove the list_del(&dev->dev_next->devlist) call from
em28xx_close_extension(), reverting commit 826915b6b65e ("media: em28xx:
fix use-after-free of dev_next->devlist on disconnect"). This restores
symmetry with em28xx_init_extension() under em28xx_devlist_mutex so that
only the primary dev->devlist is removed on disconnect.

Commit 826915b6b65e worked around an older bug where the is_audio_only
probe path called em28xx_init_extension() before duplication and ended up
inserting dev->dev_next->devlist into em28xx_devlist, which broke
non-is_audio_only dual-TS devices. Commit 95f76f51937f ("media: em28xx:
defer audio-only extension registration") later fixed that underlying bug
by moving the is_audio_only call to em28xx_init_extension() into
request_module_async(), so only the primary device is ever linked into
em28xx_devlist on all probe paths, matching the invariant assumed by
em28xx_register_extension() and em28xx_unregister_extension(). With
95f76f51937f in place, reverting 826915b6b65e does not reintroduce the
original use-after-free.

Fixes: 826915b6b65e ("media: em28xx: fix use-after-free of
dev_next->devlist on disconnect")
Cc: stable@vger.kernel.org # 95f76f51937f

Fixes: 826915b6b65e ("media: em28xx: fix use-after-free of dev_next->devlist on disconnect")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+8bd0284f384661833c5b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8bd0284f384661833c5b
Link: https://syzkaller.appspot.com/ai_job?id=7f149b8f-6c6e-4eac-80f7-75fe9073a943
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Jiangong.Han" <jiangong.han@windriver.com>

---
diff --git a/drivers/media/usb/em28xx/em28xx-core.c b/drivers/media/usb/em28xx/em28xx-core.c
index 62a1c25a2..ecbadf50a 100644
--- a/drivers/media/usb/em28xx/em28xx-core.c
+++ b/drivers/media/usb/em28xx/em28xx-core.c
@@ -1262,8 +1262,6 @@ void em28xx_close_extension(struct em28xx *dev)
 			ops->fini(dev);
 		}
 	}
-	if (dev->dev_next)
-		list_del(&dev->dev_next->devlist);
 	list_del(&dev->devlist);
 	mutex_unlock(&em28xx_devlist_mutex);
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
