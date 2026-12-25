Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211896;
	b=F5T1xfy0A45EpUw/I4OiuY4AGgxzhkx0W+77xnHXE+YRn4very6lP0N76cWAySn75KWx
	 VL0auM8cW8r6gkGljU/wtqoUqP6+PefWqsRrYTTW3UuvloQE12fkMkJ0kSKbRjRFfvtJO
	 Yf0f15DPO1RGyso9VACs3skqdnIbN+pIxZxwj/ze8aplb/t7wQv4WJIE9gZB/7jep6XRY
	 0NCnRY//HoTnEMMeHQBVq6akqrLIJb9w6rkQe9YDMBEdw5nMIq1Ri++l2KcBFX5bsRG3x
	 wavTuiQIUYQgheGunriRY/yBbOsDZUtfUEsECGNUvxcBOxfjmUd4k/4q9/9VRVwLm5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=0yzM3j71zpHwgtODpjRQmb7XEhjpMMjkJ7LW5mW6OG4=;
	b=MlsMHIsSSYgkB2q7WTy4ANavlMrk9BBat97fR5z9JhQKNiy4JEOYw+uSlrdeNhVM5UaE
	 w56lnc4RlZ8NYtH5EComFRnAvfqcvPhwiKjlsWnaiEm4PgK8e6BB6b3r76wlkopFMi9Qv
	 /r+vl+DaG7/97OacjUSzq9aZHSeEiijjgSHx9IIf2wzrdKupipeoxk6OBbBH11Ih28E6W
	 l2lkuP51CVj1dgZcrjLVNroIN7MNdnh+5Gr+wtQc/8hlJ2cDZ8hyQVrYqxixPEie5EZue
	 6jgNt2/rlmfoaORouDezJmuP+2PIWHP8FDQ6NTa2KDbz5vEV3Kjb+NlskSdshtf9QUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut+mDDoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A531E606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 15:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut+mDDoh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0C0371F000D9;
	Fri, 25 Dec 2026 15:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798211896;
	bh=0yzM3j71zpHwgtODpjRQmb7XEhjpMMjkJ7LW5mW6OG4=;
	h=From:To:Cc:Subject:Date;
	b=Ut+mDDoh364+WvwMYEIZfGhrLALqPXeoK+aWQHlYFy3u30YLS7k43ET4nyKnWKbSF
	 hR5dTtUBK6aZ+b1mEVET7+LyWfnG+zWBUGMv4a/bxOw+WdOMpky9EQZQTha1fgOR4Z
	 JuXMvNmJBHC4Oc2+zdiFNCvcI8ATBiMw2I1R70ZvBGf/sI1m87KEjanuAkyoCMQN0P
	 Sj4U4aiOF9HEpxy4aksO00oOp8dFNNF6IQhAnMXrRx5NW+EUJ0VMoxHPEqrZkKbDRI
	 RFqZwdfpApVKKckHYCH9YhYBUYFV0OvXIaklXrrqKA44gkxDvlEptagIJ1bTveMgPK
	 jAF9YvtsXTXnA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v3] dm: reject empty request-based tables on bio-based devices
Message-ID: <59b33fe4-404f-481d-a595-c3dfb1bc0172@mail.kernel.org>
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
Date: Fri, 25 Dec 2026 15:18:15 +0000 (UTC)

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

This patch and commit description were prepared with automated assistance.

Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f6d204856e6c74e2d2e6
Link: https://syzkaller.appspot.com/ai_job?id=729e4ce0-dc71-4afd-bb88-91bd29d190bd
To: "Alasdair Kergon" <agk@redhat.com>
To: "Benjamin Marzinski" <bmarzins@redhat.com>
To: <dm-devel@lists.linux.dev>
To: "Mikulas Patocka" <mpatocka@redhat.com>
To: "Mike Snitzer" <snitzer@kernel.org>
Cc: <stable@vger.kernel.org>

---
v3:
- No code changes from the previous version.
- Added brief history of the request-based type inheritance in
dm_table_determine_type() (commits 6936c12cf809, 6a23e05c2fe3, and
953923c09fe8).
- Clarified that keeping the selected t->type lets is_valid_type() reject
bio-based mismatches while preserving valid empty request-based tables and
the empty-device early return.
- Added the three validated table-load outcomes and confirmation statement.

v2:
- Removed the drivers/md/dm-mpath.c nopath_timer change and kept only the
drivers/md/dm-table.c fix
- Updated the commit description to remove the nopath_timer rationale and
focus on the empty request-based table admission defect
- Expressed generated-content disclosure as ordinary prose instead of using
an Assisted-by trailer
https://lore.kernel.org/all/4408819f-d75e-44ca-bae5-8e5b4687d032@mail.kernel.org/T/

v1:
https://lore.kernel.org/all/68b311bf-3ee8-468c-948b-8afecfe64768@mail.kernel.org/T/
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
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
