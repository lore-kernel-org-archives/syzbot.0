Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112847;
	b=SNhB/T2ZBmAUx6NCfHqLO3wdsjPJJT2taHmzlzQcmdNE8LLMy7SjL2wgwaQrK6yWXHaV
	 2ACy+kvmMBwoa5I1Xx+6b81/Za+wTjkM9qMznAU0kQ37aswzCK09BzLpGCLqHorZrmjSG
	 4/OBv5ZmgOT4iVqHR5ro1g81kuhM3Q5qNRV8KK4hscdeMx3minq/60BBn4C03PwqqrtOm
	 Wu2jvCgQ7PbDAHKoDQO57fPLPCiUG3X4O9LGr8PXHRn/u4mnQpsRsFL3OcdYOB6O9sesD
	 pkmzDwGgFHgOK58fx9waROIhkAU0KORFrRWlkBgXfa6+n28T/p6HOn+KoH+/erYwC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=1AVhLi7pm3alPNfCJ40SC6LqMJF98ZOOTCeaBphpPzo=;
	b=4PjOuy2ImPPGfofeqzPf3Nmkwu/awhi61PNPJDoGd8YAqlFp9/ZJxNmPrmWFljOv4mEE
	 y/1sU4Eaf/Yu9AIWysMIISh4U0ZLvh39CrmH3MZzC4PJnJhfjv5I0Q2gvoK/6okfiUToT
	 rzTsopO+F6CM6TSM+N9iIB1NxDOBfOxsMuSDISlMPloknLBjhPQYgX2xQPHqFufWB3Rew
	 MovV4YhOH4UNiu7eh3itraD898e8JGmYlV1gz5d8yzbB9MtO2TKADhusNaWzYbE1l1Jax
	 1Rkb0MWgRsR88HnqYKzsZutvSf3h3vMzZJw4oYa40Wti0buqBbllkM2fy6SyFQGr89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZyJKupy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 627A6606A31A
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 11:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZyJKupy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 20FE71F000D9;
	Thu, 24 Dec 2026 11:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112847;
	bh=1AVhLi7pm3alPNfCJ40SC6LqMJF98ZOOTCeaBphpPzo=;
	h=From:To:Cc:Subject:Date;
	b=gZyJKupyk6h99jfjCKFCkQTAqjMdhnaix4rRHy2ejO7lbkxXb2vY35xmqclP5g0dp
	 V7AZDg2RFOQh2+6/JnM1tKl+PNt04ZTQ8ZWJlDn+EMyP1P28QiRBHyLbVoBxt+GeOI
	 x1qXql72NQCpnYjEVEMv9950YKKsVz+U3d5Ny78/YcstuXtr8jN/205o6U2GTN1IS/
	 zWdUhVbgTeGMJ4UiA65HcuPC/EccS7LB6NQ+ZEglztcHOSzAZ7X32Ztj41TXX7hRom
	 qYL6Pk4QA09iL+DMtPLuJU8tn49OJ1PRauZIPH3npp7mLfkgXUZZW4goNttH+Elh/k
	 Og07qhyTntMSA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v2] dm-table: do not overwrite t->type for empty request-based tables
Message-ID: <2e7efe0c-44c5-4307-b00c-0db1169d5296@mail.kernel.org>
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
Date: Thu, 24 Dec 2026 11:47:27 +0000 (UTC)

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
also causes memory corruption: dm_table_alloc_md_mempools() sizes the
bio-based bio_set front pad from sizeof(struct dm_mpath_io) (the
request-based ti->per_io_data_size) instead of
multipath_per_bio_data_size(), while multipath_map_bio() uses
multipath_per_bio_data_size(), so every mapped bio writes sizeof(struct
dm_bio_details) bytes before the bio allocation. It would also allow a pure
request-based target without a .map callback to be loaded onto a bio-based
device.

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
request-based tables using the non-immutable "error" target, which must
skip the immutable target check (empty tables pass the iterate_devices
check anyway). Dropping dm_get_live_table() and dm_put_live_table() also
removes an unnecessary SRCU read-side critical section.

Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+9cf2323736f7b184d7bd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9cf2323736f7b184d7bd
Link: https://syzkaller.appspot.com/ai_job?id=67f48265-4d8e-4dff-b64e-16a4d1432c7f
To: "Alasdair Kergon" <agk@redhat.com>
To: "Benjamin Marzinski" <bmarzins@redhat.com>
To: <dm-devel@lists.linux.dev>
To: "Mikulas Patocka" <mpatocka@redhat.com>
To: "Mike Snitzer" <snitzer@kernel.org>
To: "Mike Snitzer" <snitzer@redhat.com>

---
v2:
- No code changes.
- Commit description: explicitly described the memory corruption where the
bio-based bio_set front pad is sized from sizeof(struct dm_mpath_io) while
multipath_map_bio() uses multipath_per_bio_data_size(), writing
sizeof(struct dm_bio_details) bytes before each mapped bio allocation.
- Commit description: clarified that the early return for empty tables is
needed for the non-immutable "error" target, not to skip the
iterate_devices check.

v1:
https://lore.kernel.org/all/dafa5c81-f95a-4728-9819-aac273228d70@mail.kernel.org/T/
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
