Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549993;
	b=A0MOvcX/M/nhWxUX++i1Tv2MQ7Qo0829HNAGtGWfozZ2CAH3PRm3jR5ynXUypNXN76Cq
	 qNiAd+/iiZSs/jbmFiBk4i1OFQbOyHg6M0y4+4Z/vEgFQIm/g+PPi0ZvS6VmRyOvbtL8g
	 /0NbIXJd9pO/vd30DtPoBTFddrSSVU9dp50z5RBdf8dffA9ba2V+suZj6ZKaDzttiBwuy
	 Cx6gI1Au6ot1L1RpNsqpiea8OF4fkck+9Yh8tG7Quz+sqg6NPiOAdiRZ9YrSDnYsTN1Zz
	 CQfOXjYB9zJqJILKHt/NYzhSXpW/jyTAL/tCWrrbnktEQZfvs0DEP90eELF11SlG4Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=gwVR6ThgznpHBI1wXp4i/j35ZfIXQFj4HfeZhQncB4U=;
	b=Ja//Tw81++Ix22m06+ygUXHKssDjUkh6135Ub30b5qN22aKu70jvSoz0F3TYmu4ySNWH
	 CM+M2al5G60TKdS5xVACHvw140wQOVpXzosrMq/VbWfg/Uikae3qjlAdXMWk8g289CgV0
	 TSfgfP+/LUcT8PDG6R1D4rGYT1cC8emonObmkaU9HO3v+HAw1IbAi7JMKfImMRpUAdsd5
	 0gcbasoD5BRMREZZPWPKKOdjBUnAEFcaOI2/k9dcJGqo25pgpHGK19L6813L/G6jawJ7x
	 9F9h6q1z3jKtEHMW4aPAxxTvj4e7hqUCqimNsG+YTePsQVAYeKtKfQp9H3PEZNIsjjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoR0++1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D06AC606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 13:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoR0++1d
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 843741F000D9;
	Tue, 29 Dec 2026 13:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549993;
	bh=gwVR6ThgznpHBI1wXp4i/j35ZfIXQFj4HfeZhQncB4U=;
	h=From:To:Cc:Subject:Date;
	b=XoR0++1dkvF0tkcabevLR5LWh3hHbfl5fQdkAsKrK0I0mQjEg5428LJr92ee9dOqn
	 70kdAtTSHUqaDJUJmyhi3i9/AnttOcwtiVlbCMknXrN9jKwoIsVJKFVec/hSg6Gxq0
	 40Y/8xFVxnzwnUJ9YbweUgK8dJfIBZAMOxMk7PnaueKvvlLBB+D9fyxED1yKrNWCQ9
	 oCIWUAp6b/L84CWKSd+ApQJOolDmHqoS9wpvM7RdZZfN/ZH1BqqsU+SwfrnQjOShgv
	 GIU2Zqxt6SNRSCDt8NfspNdm3wdS9qIP8jHJV+BMWSetIT6YcemSTd654HUXGHaeud
	 YYY+baMa8T31A==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: immersa.bartosz.chronowski@gmail.com, nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v4] dm: reject empty request-based tables on bio-based devices
Message-ID: <cef641b5-2587-4e10-b734-90c961f6345a@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 13:13:13 +0000 (UTC)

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
To: "Alasdair Kergon" <agk@redhat.com>
To: "Benjamin Marzinski" <bmarzins@redhat.com>
To: <dm-devel@lists.linux.dev>
To: "Mikulas Patocka" <mpatocka@redhat.com>
To: "Mike Snitzer" <snitzer@kernel.org>
Cc: <stable@vger.kernel.org>

---
v4:
- Removed the automated assistance sentence from the commit message.

v3:
- No code changes from the previous version.
- Added brief history of the request-based type inheritance in
dm_table_determine_type() (commits 6936c12cf809, 6a23e05c2fe3, and
953923c09fe8).
- Clarified that keeping the selected t->type lets is_valid_type() reject
bio-based mismatches while preserving valid empty request-based tables and
the empty-device early return.
- Added the three validated table-load outcomes and confirmation statement.
https://lore.kernel.org/all/59b33fe4-404f-481d-a595-c3dfb1bc0172@mail.kernel.org/T/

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
