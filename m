Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447581;
	b=NJDUhYqBeWyWexgoLQbpAoABxzUUQqM2lh2Z8A8rtek1m+Fi3mYxu7Szh5b4NEwIV+eB
	 ZaBmsFjH8kaOgb5goiwVW04ABrfwRTjGdAYK/gNJPESC88FAnuC3vppTcYgASmQPzGXDw
	 CTg3Afzc0hHGUTIfFmDrAbfBqZenkKYKl7/8GoGcmdUXP+Ugj/dZ6uoBM5nxLcitdYnw2
	 XJ6QqBwldsrvCjcNzEGwtlPe1dyzryaIyiG9dyx3cieaSoDW1oYw9TV2z6/OGSuQQ6gyx
	 tR70V4inSWg9e+O7rxJgxPmwTtaL1UyrRa9vCxXYcEu5g1fLjFN9Rzt1kxGikgeAgTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=7TrFCJZ5qi8JPp8xWNCC/qy0174duusqCAHGiQz4t4c=;
	b=rrhfbnqlnrXOjLAbb0MS5rrm+T7tMX5Gi/dAEK453haBqis9GewwZ5WXobHtlf6qIL82
	 7oijdH+wyc0OazkplquksosgDyos+0VGhQ6wLAEfCw7uZ5TvBfBxrpa/L3X0HUPvPNg1v
	 kyKpeTuz1Aulgg7K3kBrSfcO0piFzrkbN52OmUqqLak0SVDNtc2hp1kZ+cB5BVVSscm5m
	 tVNLHG4er282WpCM/tZlG+dYmjqMcVC1MisNL0+4rjRJrzYtGSc+P5DJMLvleq4/Ve70u
	 dCJFutBf87FQ97+XY2ArNQqqANlLzTq3g+dStgieFJUIzO0Pd4ogY5CxqXCYcVT+SHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5utM8TR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4CB2F606A31D
	for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 18:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5utM8TR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C155E1F00936;
	Wed, 16 Dec 2026 18:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447580;
	bh=7TrFCJZ5qi8JPp8xWNCC/qy0174duusqCAHGiQz4t4c=;
	h=From:To:Cc:Subject:Date;
	b=G5utM8TR08SmIpbK0rrrcryc+GLSTM+U1GGUSdmBOqHitjBdVIiWwVoKru6dPyr/O
	 riEot/Rba4eoM1cz8Cw1p0ukDe2RACnrLwnUNLaF+d53R9dBavOJYNVBivF/fF/8P9
	 ZZQcuaB9fvzIdryl0FoTLt8/dIyfs6RBo7AaAifzPOFl+oz/GnfHXMWVBSK/if5DhP
	 dKbHznuzRXDau7cDIIX36CYrCxj0ErHdfEV6CsHXoj4+a6yISuB9FecoYSnD3c/wl6
	 yt6pzX7x/1DtAfT5siMd5XHPYF7xX2GDzt2zGrXsQ8cT1KUBuGejaCREVZkzR8C7VN
	 G886Jt/oV9hCw==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] dm: reject empty request-based tables on bio-based devices
Message-ID: <68b311bf-3ee8-468c-948b-8afecfe64768@mail.kernel.org>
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
Date: Wed, 16 Dec 2026 18:59:40 +0000 (UTC)

In dm_table_determine_type(), the request-based verification path
overwrites t->type with the live table's type when the new table's device
list is empty. If a bio-based mapped_device is active and userspace loads
an empty request-based table such as a multipath target with zero priority
groups, t->type is overwritten from DM_TYPE_REQUEST_BASED to
DM_TYPE_BIO_BASED (or DM_TYPE_DAX_BIO_BASED). This bypasses the
is_valid_type() check in table_load() and binds a request-based target onto
a bio-based device whose md->queue->requeue_work was never initialized and
whose bio mempools lack struct dm_bio_details padding. Subsequent suspend
or path-failure handling calls dm_mq_kick_requeue_list(), triggering
debugobjects and workqueue warnings on the uninitialized requeue_work (such
as "ODEBUG: assert_init not available" and warnings in
__queue_delayed_work() and __queue_work()). In addition, multipath_ctr()
arms m->nopath_timer via enable_nopath_timeout() before table_load()
validates the table type or initializes the device queue, allowing
queue_if_no_path_timeout_work() to run on an unvalidated or rejected table
when queue_if_no_path_timeout_secs is non-zero.

Remove the live_table type inheritance from the request-based path in
dm_table_determine_type() while keeping the early return when the device
list is empty, since DM_TYPE_REQUEST_BASED is the only request-based mode
and preserving it ensures table_load() rejects incompatible bio-based
devices while still allowing valid empty request-based tables. Also move
the initial enable_nopath_timeout() call from multipath_ctr() to
multipath_resume(), guarded by !timer_pending(&m->nopath_timer) under
m->lock, so the timeout timer is only armed once the table has been
validated and activated and existing timer progress is preserved across
suspend and resume cycles.

Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f6d204856e6c74e2d2e6
Link: https://syzkaller.appspot.com/ai_job?id=b3bc5962-a8f3-4ff0-9b30-914550b98722
To: "Alasdair Kergon" <agk@redhat.com>
To: "Benjamin Marzinski" <bmarzins@redhat.com>
To: <dm-devel@lists.linux.dev>
To: "Mikulas Patocka" <mpatocka@redhat.com>
To: "Mike Snitzer" <snitzer@kernel.org>
To: "Mike Snitzer" <snitzer@redhat.com>

---
diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
index d2e94b96d..4113e2072 100644
--- a/drivers/md/dm-mpath.c
+++ b/drivers/md/dm-mpath.c
@@ -1259,10 +1259,6 @@ static int multipath_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 		goto bad;
 	}
 
-	spin_lock_irq(&m->lock);
-	enable_nopath_timeout(m);
-	spin_unlock_irq(&m->lock);
-
 	ti->num_flush_bios = 1;
 	ti->num_discard_bios = 1;
 	ti->num_write_zeroes_bios = 1;
@@ -1773,6 +1769,8 @@ static void multipath_resume(struct dm_target *ti)
 		set_bit(MPATHF_QUEUE_IF_NO_PATH, &m->flags);
 		clear_bit(MPATHF_SAVED_QUEUE_IF_NO_PATH, &m->flags);
 	}
+	if (!timer_pending(&m->nopath_timer))
+		enable_nopath_timeout(m);
 
 	DMDEBUG("%s: %s finished; QIFNP = %d; SQIFNP = %d",
 		dm_table_device_name(m->ti->table), __func__,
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
