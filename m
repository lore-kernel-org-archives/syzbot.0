Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459221;
	b=fyAT2lRKg1jyQ7raC8ZFDvnsaRFcolWvhZbTx1sJuo0are3tEnUTt8OjtrjNxalFA0tH
	 vub5/d8yBNvU4wXQPitSLmEtlSQZhpsFMf5u0LSRUVAKMMaYblpobCiPUVRqhhwHcEfjG
	 qfeDq6mccs4L2NFISTuKneUwKZ/g20FvZO5ZmvkBVTSdxnpOXGYLtpNrvloY1PyxrnhsY
	 szqyyEaLFkCNhqYOxpnAZ5t+86VHS224SZFFfhQ/R2tDq0XnBtRRL4VQIFr2Q2E+libxJ
	 rfslbSR4aADJ0L7b6+90QstmyB0g7rSH3nyEhF3K3YlzSYBXjbEl6qlYHMsmg5dWqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=9qFlBbviOiqhRt8Wzjl0Mcl/Fn3TQsbobNhZJ3ukC4A=;
	b=RTQ33rwAQ2Xldj0NPyEsR+Qul3LUTfmFcjeJvCsiU4rAOprYN9BvT/PKEEQgwzAvRcV4
	 YHjp9vS34Ze92uKFZUzVAAubE+rX1+xXHSQ08x3EeqpLQDCvyBHcpj7byo/2Nm1iADJbD
	 HKrU4g4qhu/LMKglXR+nwn8jKme+3rQvan4qQX5qQEyHiih10DPr1llRezs3pTE/W7dQk
	 KuQBbfclzA7//ziCHkf+sJa1qmL2dqTAvK6bX5ISHVCcHFz3yh9tOiQeajNva9tVZWBmb
	 y5k6wsS+J4JNw0IpmBOTzGYLKqOMJ//2qARucEitcUwkw1yuJ9f6TS7wGRsJbzup/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uze0V+QC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F0E67606A31D
	for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 22:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uze0V+QC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B91F71F00936;
	Wed, 16 Dec 2026 22:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459220;
	bh=9qFlBbviOiqhRt8Wzjl0Mcl/Fn3TQsbobNhZJ3ukC4A=;
	h=From:To:Cc:Subject:Date;
	b=Uze0V+QCjJj7Jofkc5SEVZlCa9+U2joDZ4diVqLcRbzwgbPH6uhulcGwYHVNPRKw9
	 /0+dkLbRFpOltMOojp/iy5lKvXoUwtczbCxoeQb/GcqXa/DIe5ne3E5spI3voZi0Af
	 328bfuLTUwOdmHfRKKac4/2nK2feed0SMKUWQ/tlaPi3YJsbObId479bZ8m+KZeYuC
	 BB5lp0yXQW6N2X/bRodGezsHGTKbsuP0Ofn5XZ9jro/coFTwEgACDB5cXBZvpoLsKu
	 HMjcvWdPngOsTzchd8a5KaYcoBY5zOHbAw7+5RLFO0B2nbvYC839aNUf1tCIacqMmR
	 iCHAaalUEYnmg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] dm-snapshot: fix double vfree on alloc_area() failure
Message-ID: <80328a0d-0729-4d41-820d-d696549783fb@mail.kernel.org>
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
Date: Wed, 16 Dec 2026 22:13:40 +0000 (UTC)

In drivers/md/dm-snap-persistent.c, alloc_area() allocates three
chunk-sized metadata buffers (ps->area, ps->zero_area, and ps->header_area)
using vmalloc() and vzalloc(). Previously, it stored each pointer directly
in struct pstore as it was allocated, and on failure of the second or third
allocation, the error path called vfree() on the earlier allocations
without resetting those fields in struct pstore to NULL. When
snapshot_ctr() subsequently fails and tears down the exception store via
dm_exception_store_destroy() and persistent_dtr(), free_area() calls
vfree() on all three fields, performing a double vfree() and triggering a
"Trying to vfree() nonexistent vm area" warning in vfree().

Stage the three allocations in local variables in alloc_area() and assign
ps->area, ps->zero_area, and ps->header_area only after all three succeed.
On failure, free the already-allocated local pointers and leave the fields
in struct pstore untouched so they remain NULL (as initialized in
persistent_ctr() or cleared by free_area() before the second call in
read_header()), making subsequent cleanup in persistent_dtr() safe.

Fixes: 7c9e6c17325f ("dm exception store: refactor zero_area")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+a3ccc404fc43622ae50d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a3ccc404fc43622ae50d
Link: https://syzkaller.appspot.com/ai_job?id=974611ec-08c7-4bef-880c-c4128b5643fa
To: "Alasdair Kergon" <agk@redhat.com>
To: "Benjamin Marzinski" <bmarzins@redhat.com>
To: <dm-devel@lists.linux.dev>
To: "Mikulas Patocka" <mpatocka@redhat.com>
To: "Mike Snitzer" <snitzer@kernel.org>

---
diff --git a/drivers/md/dm-snap-persistent.c b/drivers/md/dm-snap-persistent.c
index b587ee733..2187d0a80 100644
--- a/drivers/md/dm-snap-persistent.c
+++ b/drivers/md/dm-snap-persistent.c
@@ -171,6 +171,7 @@ static int alloc_area(struct pstore *ps)
 {
 	int r = -ENOMEM;
 	size_t len;
+	void *area, *zero_area, *header_area;
 
 	len = ps->store->chunk_size << SECTOR_SHIFT;
 
@@ -178,25 +179,29 @@ static int alloc_area(struct pstore *ps)
 	 * Allocate the chunk_size block of memory that will hold
 	 * a single metadata area.
 	 */
-	ps->area = vmalloc(len);
-	if (!ps->area)
+	area = vmalloc(len);
+	if (!area)
 		goto err_area;
 
-	ps->zero_area = vzalloc(len);
-	if (!ps->zero_area)
+	zero_area = vzalloc(len);
+	if (!zero_area)
 		goto err_zero_area;
 
-	ps->header_area = vmalloc(len);
-	if (!ps->header_area)
+	header_area = vmalloc(len);
+	if (!header_area)
 		goto err_header_area;
 
+	ps->area = area;
+	ps->zero_area = zero_area;
+	ps->header_area = header_area;
+
 	return 0;
 
 err_header_area:
-	vfree(ps->zero_area);
+	vfree(zero_area);
 
 err_zero_area:
-	vfree(ps->area);
+	vfree(area);
 
 err_area:
 	return r;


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
