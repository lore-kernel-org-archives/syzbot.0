Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051015;
	b=3Mk/5JVquj3tAFvqEet4vXeBuxYxwLInzgQ11Tb0nyzQu3fdZaA9aHUtcHPEQ0Jk7Mnc
	 ObF1ix39GamXZ2C0XS/waZQOSzgNXAR9zkIs6tJX4UJ7Y+P3Lm/o89yS6fGK73YtJRHHY
	 iHPCFeygS4aFomJPLKkeE7cIjr5rRW0rOYbhydZdyTIw2hNRlh/AA9DpwFIJADJLcVVTI
	 jrJ0gbxA1Nc4k4BI4JioR90/Ux+8HasdWKVSh5UVmnUuYmdW+04nPjTzTVQhYf+UZ+zoa
	 OhywsiYtBWtkE0VRJzkLNDdDrj813yFiU1B34fnjqCuqwt714zmr7zXuzeQhJly3Www==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=G5wUJBYBx+woaSgxgq/YsNsFC9eFONNmSCjUQllbueU=;
	b=g9rJcXqhutypz/WCDAbXKbeJAkQ5bA5TJXHLZVXyFy+wx0A3yTJ00RkbS6PpTRjoLIxM
	 Sru0BiZlDi5Cz+5DfAQXSAbhrAybQIpx9+Yfa2R1I4vsIxdiUmVgSIjNzVqeiNvP/ckSH
	 MubmII/6MghShHoChUFzG6ZjP8+e/Qs89TA80yRzTSBfTHdXKE4D3ChpdwA22rC6i7+Kk
	 uc07P0GTm53j/6jUbaCFFnvDzk/oKMMvfounGzbilTYafzfCAom/W1GeCfsQ7VtibPcAl
	 BmUkV6yKFH2q+KLFDpIu/xm3Aysuel+ogmD+eMD32pjedDDXcRmrof++ZmS09qD3BkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/y6Dynk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B8926606A31A
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 18:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/y6Dynk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 46BE21F000D9;
	Wed, 23 Dec 2026 18:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051015;
	bh=G5wUJBYBx+woaSgxgq/YsNsFC9eFONNmSCjUQllbueU=;
	h=From:To:Cc:Subject:Date;
	b=c/y6DynkXaDBkQGAfSwfXuL/nUtju/PqAhZzMyLsIx/iBCIZD8rYCN5r9SGkhtXA0
	 s3zrc5TJiYu5chxZJkOUN7bhpqDJuUBLrcRDevyLuURSUyKTlyileHJ1DRHqvPzw1s
	 u0pGolBd5lwKIRh++W/XFDdKs4l5dLpDSSxQwyPIBm7XFRX/FJoTkbmSEUm2eI1GqF
	 ukOy75IRr67pe5gzJVw/4Dt0KTri8ZdoO2JcfX/YW1+tYsI2WNMsKwmZbq311SAPkE
	 gYqHOMMhfXW9oJ418rQj9jUPMZnKbjCqUzSo1EDzRwor2Pd28SRGmIS/0E4KZpkgqJ
	 mpAOnU4UzkExQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] dm-table: do not overwrite t->type for empty request-based tables
Message-ID: <dafa5c81-f95a-4728-9819-aac273228d70@mail.kernel.org>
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
Date: Wed, 23 Dec 2026 18:36:55 +0000 (UTC)

In dm_table_determine_type(), the verify_rq_based path unconditionally
overwrites t->type with live_table->type when the table has no underlying
devices. If an empty request-based table (such as a multipath target with 0
priority groups and the default request-based queue_mode) is loaded onto a
mapped_device whose live table is bio-based (DM_TYPE_BIO_BASED or
DM_TYPE_DAX_BIO_BASED), t->type is silently changed to the bio-based type.
This bypasses the is_valid_type() check in table_load() and allows a
request-based target instance to be bound to a bio-based mapped_device
whose md->queue was never initialized via dm_mq_init_request_queue(),
leaving md->queue->requeue_work and its embedded timer_list
zero-initialized.

When such a mismatched multipath table is suspended with
dm_noflush_suspending() returning false, multipath_presuspend() calls
queue_if_no_path() and process_queued_io_list(), which sees m->queue_mode
== DM_TYPE_REQUEST_BASED and invokes dm_mq_kick_requeue_list(). That
reaches kblockd_mod_delayed_work_on() -> mod_delayed_work_on() ->
__timer_delete() on the uninitialized timer_list, triggering an "ODEBUG:
assert_init not available (active state 0)" warning. The same type mismatch
also causes dm_table_alloc_md_mempools() to size bio-based bio_set front
padding using the request-based ti->per_io_data_size instead of
multipath_per_bio_data_size(), and would allow a pure request-based target
without a .map callback to be loaded onto a bio-based device.

Remove the dm_get_live_table() lookup and t->type = live_table->type
assignment from the list_empty(devices) branch under verify_rq_based,
leaving only the early return 0. That inheritance was added by commit
6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table
is loaded") to preserve all_blk_mq and distinguish legacy from blk-mq
request-based types; DM now has only a single request-based mode
(DM_TYPE_REQUEST_BASED), and every path reaching verify_rq_based already
has t->type set to DM_TYPE_REQUEST_BASED. Preserving t->type lets
table_load() reject bio-based to request-based transitions with -EINVAL via
is_valid_type(), while keeping the early return preserves legitimate empty
request-based tables that must skip the immutable target and
iterate_devices checks. Dropping dm_get_live_table() and
dm_put_live_table() also removes an unnecessary SRCU read-side critical
section.

Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+9cf2323736f7b184d7bd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9cf2323736f7b184d7bd
Link: https://syzkaller.appspot.com/ai_job?id=de214094-bdf9-42fc-9392-76e1da74c4cc
To: "Alasdair Kergon" <agk@redhat.com>
To: "Benjamin Marzinski" <bmarzins@redhat.com>
To: <dm-devel@lists.linux.dev>
To: "Mikulas Patocka" <mpatocka@redhat.com>
To: "Mike Snitzer" <snitzer@kernel.org>
To: "Mike Snitzer" <snitzer@redhat.com>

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
