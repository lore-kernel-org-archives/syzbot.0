Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554254;
	b=UlY0Nw+FlR2oIUvUlXCb6A6TAyDNk8vlExPF292jkPYPh0rN+85fGf1q43hI2G+qDgmz
	 Yi+kZhE6Cs7DRBZRzpezJr5WpuHqY6OL2y0Nd2hWmR+fJVZ24+sm49NbxWxWvdSKZD6m7
	 T7vxkbFntvStYsK78GOZMai3IAev1O2iaCqvy43XgGiVfPUM73agg+92QpQLlHuMPJy6L
	 eJlwtaT1gycoNBr7eliQnhKHzNYnHUNVRYeHHrQOd5vCsNfiqbJQgW5mLOQ0AUC9sXjok
	 UkGOO0RsJW4voyNSuBJfYzN9wlfC/b4NLHJZpAFQT+O6/EN9STS+D6B53BMfRYcHbWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=YlIQpAVY5dR6gvMboO2hwQsDjv8VABpQErKhNodoWGg=;
	b=CLVO+0d/uNxGa9MnFyVKc8nmJEve+v6AnbvKbX+BxT5YWCaDkWdJyK/kBy46802qB31t
	 XFhiSGb60h0cIDAp1GDJnneprMV0+qYSzdogFWOKHkaQwCixCBttYFrE6ufBn5zT9uO9v
	 TMxLQxuyBO95NqPSGeHkMIG0/6eR71uaBm850CX3o7iPLN1vuaHDmuKuS7Ln+7lzYNvzw
	 pZ1RgDgcT0VCEmIoD01sH0fLx4pFi3PgJAQkx3VrkqIRSIdKHbkTZs03l8ct74K2n8LmT
	 uBeGdxHNsOtUgWUG5IxUnNBc5RZakGUZ3zdmzgfb646y4D2MEgxw38cwqQ01Vh/hcqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6LJIVnv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 389B4606A31F;
	Tue, 29 Dec 2026 14:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6LJIVnv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 669041F000D9;
	Tue, 29 Dec 2026 14:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554253;
	bh=YlIQpAVY5dR6gvMboO2hwQsDjv8VABpQErKhNodoWGg=;
	h=From:To:Cc:Subject:Date;
	b=Z6LJIVnvmen3B6u+bcBGxesZlyc8sBto8Vi+DpmAN8KD2smwnl7WjLi8Ng8+6j353
	 RT4MHVDPncV9ufkQwN7UP5p5WYZTwh0fbxRC7pKn18CXp+8AAdJKZGpxpPR6HVNUUw
	 O0i9SaIu0FWZ3I6t04L94bg08uDvheIhFMhpopLWxT7sF2PdR34x9S+4NqyiEWE9N5
	 iSv5c+FluCsB0Xgp6ubJnpygYsDWpQAHtpySSLTlGI76quPEVvQ55RSE8X4jT96qg4
	 EOpwu0uZa65iTjKPBYC4w12uTMLPYtsZHmh37EOLk2ov6zSzPvdy8LOuyCyQ3wxao0
	 Fety/tKOOw7lg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Bart Chronowski <immersa.bartosz.chronowski@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, <dm-devel@lists.linux.dev>, "Mikulas Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>
Cc: nogikh@google.com, stable@vger.kernel.org, syzbot@lists.linux.dev
Subject: [PATCH] dm: reject empty request-based tables on bio-based devices
Message-ID: <d94ef8f0-22c0-405a-a29c-3048de56e77e@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 14:24:13 +0000 (UTC)

From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>

In dm_table_determine_type(), the request-based verification path
overwrites t->type with the live table's type when the new table's device
list is empty. If a bio-based mapped_device is active and userspace loads
an empty request-based table such as a multipath target with zero priority
groups, the target retains its request-mode private state while t->type is
overwritten from DM_TYPE_REQUEST_BASED to DM_TYPE_BIO_BASED (or
DM_TYPE_DAX_BIO_BASED). This hides the type mismatch from the
is_valid_type() check in table_load() and binds a request-based target onto
a bio-based device whose md->queue->requeue_work was never initialized.
Subsequent suspend calls multipath_presuspend(), which reaches
dm_mq_kick_requeue_list() on the uninitialized requeue_work, triggering
debugobjects and workqueue warnings ("ODEBUG: assert_init not available"
and warnings in __queue_delayed_work() and __queue_work()).

Request-only type inheritance already existed before commit 6936c12cf809,
and it was restricted to a request-based live device. Commit 6936c12cf809
moved that handling under the verify_rq_based label so it could also copy
all_blk_mq. However, that move dropped the request-based check and allowed
copying a bio-based live type. Later, commit 6a23e05c2fe3 removed the
legacy request-based I/O path and all_blk_mq, and commit 953923c09fe8
renamed the remaining mode to DM_TYPE_REQUEST_BASED. Only one request-based
type remains, so compatible empty request-based tables no longer need to
copy the live type.

Remove the live_table type inheritance from the request-based path in
dm_table_determine_type() while keeping the early return when the device
list is empty. Since DM_TYPE_REQUEST_BASED is the only request-based mode,
keeping the selected t->type lets is_valid_type() in table_load() reject
incompatible bio-based devices. Valid empty request-based tables still pass
is_valid_type() on request-based devices and keep the empty-device early
return.

For table loading, a live bio-based device with an empty request-mode
multipath table is rejected with EINVAL, a live bio-based device with an
explicit queue_mode bio multipath table is accepted, and a live
request-based device with an empty request-mode multipath table is
accepted, including table replacement. This has been confirmed in
validation testing.

Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f6d204856e6c74e2d2e6
Link: https://syzkaller.appspot.com/ai_job?id=c3ba3e76-0a32-4962-9555-e09a42e2acd4
Signed-off-by: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>

---
diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
index 48f25ab6b..a95a0ecc0 100644
--- a/drivers/md/dm-table.c
+++ b/drivers/md/dm-table.c
@@ -983,16 +983,8 @@ static int dm_table_determine_type(struct dm_table *t)
 		return -EINVAL;
 	}
 
-	if (list_empty(devices)) {
-		int srcu_idx;
-		struct dm_table *live_table = dm_get_live_table(t->md, &srcu_idx);
-
-		/* inherit live table's type */
-		if (live_table)
-			t->type = live_table->type;
-		dm_put_live_table(t->md, srcu_idx);
+	if (list_empty(devices))
 		return 0;
-	}
 
 	ti = dm_table_get_immutable_target(t);
 	if (!ti) {


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
