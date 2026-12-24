Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131869;
	b=pQaNZvvP3xs1gR6JoQavfO11kIwaB4jvoSvczKdBv5V9GzW7UoiVymKqYYWlfD4Mw7dU
	 U+48QbiUFelHLaW/71rL4eihNL1LLE8EETJYFQAyqTblYUUt18njMcYTYH5WqscL0nbFa
	 XzGfnDe81yx9y1+Pop5XSse+YrKE24qHcEk4x41LXQhG1SHRQYWO+Em4ELeMP7fRM6i7v
	 6N93xDrWnSBmQugZmuavEnohUlPZzKwnmOAyVAN+KAl0CMrWysc+zllzkKkCYVYAvvWgr
	 Adnd+0vZTMXKB4NdW8B9fS8SPrARs+ZVdoiRGjqE1wsRdra7pCTpYa4nwwhqlzLBkpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=F0ReDASgFOeBtf83EpexD1DxrsorbcLG3hjGiPX4gdk=;
	b=UwZlPehsD5ZYwlC2xf25cv6UwAhQ2XKv54BqALQ+d2cBSoySV0OAk9C3tgFXWTBX5oz5
	 b4c3LeVYH7wK/WyGxqMJrQOwBP4rB3ISU8xEnwhdyRUhimY/LDXWWpNIV3QPCotDUwCQk
	 RDyNvcK0pbMTXDsaZLKvmIhhlESA79MLhUrZEstX0HEkx/+XoLYaSoIOcidmNQGYu64gT
	 SQfSvPAP6yzoNlTjX9m8arQ+7Kw2i5ToqpXtJ9/akPldKUFuqiMwftbfnzd5Mj1ZTsMhP
	 Vz5oA+/rk2G0D7GGj6nCCUoRJoO63waaj4S+wpxbo2mJiUXZT8GN0lGEJEqLjx6XG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx7p3cCX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1B167606A31A;
	Thu, 24 Dec 2026 17:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx7p3cCX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8BC8A1F000D9;
	Thu, 24 Dec 2026 17:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131869;
	bh=F0ReDASgFOeBtf83EpexD1DxrsorbcLG3hjGiPX4gdk=;
	h=From:To:Cc:Subject:Date;
	b=Tx7p3cCXJ+7Fo+qW+UCsfxorTsws9Cw/KhzKQqZaAs2Ibldavpt+HIH8QvuQWfmJ7
	 muSrAwF0hfGWiaprt5E/bPP4vks2Fu0toMzD63hbNB2Agsa4F2VKm8vKnreQGSQljC
	 vbJJBWd3Qevsq+LciGFmweiErVsjXQovS52rNUnD1QqYnaF31WmiNNM75kEAQKBYwq
	 REq9QaPVKBW9HNJQZi7tk4ziZZsDMVS04FEUQb0gZtpGRXFazl4Udrj4WSqfXsKYtW
	 gVfUzIUPvUlzjGyrw+DfpbOJ3tYDna9ztVx6YQpwq5FNyID3O9OFWCVvY72vkKHt7B
	 bDCts3zNc66yQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Aleksandr Nogikh <nogikh@google.com>, "Alasdair Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, <dm-devel@lists.linux.dev>, "Mikulas Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mike Snitzer" <snitzer@redhat.com>
Cc: syzbot@lists.linux.dev
Subject: [PATCH] dm-table: do not overwrite t->type for empty request-based tables
Message-ID: <730c604d-693e-449d-a09a-d72927a05ae9@mail.kernel.org>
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
Date: Thu, 24 Dec 2026 17:04:28 +0000 (UTC)

From: Aleksandr Nogikh <nogikh@google.com>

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
Signed-off-by: Aleksandr Nogikh <nogikh@google.com>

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
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
