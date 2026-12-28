Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467543;
	b=E1S1fFzvQ7h05reKmBSqIjWtpo/HXhzLjSRBl3peORdkSkvVJE5fS6N7D+8BypbPUgOJ
	 Ws8q8VuKOvGHuVVfDlj66IfKKpdEmLZ7jq8RIjOxZjxaEhujSnfZcBCVDT80/k4zlqh27
	 A1mtIOVv+T21Tk7GPDPIf+VzJGyYWYoqzxOWplq+IMqxYtv89FUG/wN3qwTjhsV1vMGx+
	 Hq3zuEZAhT5F7EWIVtYdQBhvtEutGwjajWxF1Qkc4agULHhklymhJy6ZMNUjpH+YN4spi
	 zfTj5F6Kr1JnfTO+7Vj37jXcu4d0cXNE57RN0nPcXQwDnZznbcqj8YJ5MKsxjU02RcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=6dzb6trK6v31l+/wUYK63aSb1RKpxJs3xdWka9dWRZQ=;
	b=fcOMeYhXpvGthn/bjs+6qSludUKb9X8G9X7BI0RWURxpw71AzZwENQZEGOADJ6qge2Xm
	 DBKBDlVvHQjeBz9q3Z4Dmgd8dMl2hFCy2z4RYybB6Ta2ukTYXCatgj1c86LlbEKODSsWu
	 n1S/G40KbU109af9fgDyJGIRGFLXaV3YzWtrF/oBrH5HoYlpb8+ItOO4b5Vc5upupsR27
	 Q7WVdc33aF1pQNihnsNNI5kMmo/52Sbjpruf+YN3Jvgu0QACmPIK2gZ/6SxKCvisclwcc
	 8q0Sa/f5cbArrBkP3x5Ks32LePx41ZB9lX33N92y4cjQy2dnftOXlei7OaSO3ikPWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXZeNx50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0B824606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 14:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXZeNx50
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C7B6B1F000D9;
	Mon, 28 Dec 2026 14:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467542;
	bh=6dzb6trK6v31l+/wUYK63aSb1RKpxJs3xdWka9dWRZQ=;
	h=From:To:Cc:Subject:Date;
	b=IXZeNx50Oq376NU5ZN87jeJro3NDBWCzehTvRbgj/C5hIdzw7p3pwF4PxzrlYXsPC
	 p4QFINgoPRzzdhxeOfS/wDxwdrBDUUJzm89JizkEsxEW6WdLatXhRY+KehmjazFerT
	 fIJPaexP5sA/kLXFTtxJey1loEFoXnqlvBzthnVsx6EtJModfuMOf0kB7WG+n4Z9OD
	 hmO9xLm1BiKXH5Vvd7G6SR4uMmWXTF48ilsodYCFXf6fuOTvvhqOyHHWu+X87ncXAm
	 JSQV1p7fhC92kmLif7u6mTvlklLPF6PmB1Qkh+LVhPHOMzv0FmQKN5nhm/du1Nea9T
	 EEj7+HilK6Now==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] md/raid1: skip no-op reshape and reject reshape during recovery
Message-ID: <16173f25-110d-4055-b76c-e8f00b9aef3c@mail.kernel.org>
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
Date: Mon, 28 Dec 2026 14:19:02 +0000 (UTC)

Writing to the layout or chunk_size sysfs attributes unconditionally calls
mddev->pers->check_reshape(), which for RAID1 invokes raid1_reshape().
Because raid1_reshape() does not return early when delta_disks is zero or
reject an active recovery or resync, a no-op write (such as writing 0 when
layout and chunk_sectors are already 0) reallocates conf->r1bio_pool and
conf->mirrors and frees the old conf->mirrors array. Although
raid1_reshape() calls freeze_array(conf, 0) first, get_unqueued_pending()
subtracts conf->nr_queued[] from conf->nr_sync_pending and
conf->nr_pending[], so sync r1bios queued on conf->retry_list via
reschedule_retry() cancel out nr_sync_pending and allow freeze_array() to
return immediately. Since raid1d() does not check conf->array_frozen, it
can dequeue a sync r1bio and read conf->mirrors[i].rdev in
sync_request_write() after raid1_reshape() has freed conf->mirrors,
triggering a KASAN slab-use-after-free.

In raid1_reshape(), return 0 when mddev->delta_disks is 0 and return -EBUSY
when MD_RECOVERY_RUNNING or MD_RESYNCING_REMOTE is set in mddev->recovery.
These checks prevent reallocating or freeing conf->mirrors and
conf->r1bio_pool on no-op calls, disallow reshaping while a sync thread is
active (matching update_raid_disks()), and avoid calling md_allow_write()
or allocating resources unnecessarily. In layout_store() and
chunk_size_store(), only stage the new value and invoke check_reshape()
when n differs from mddev->new_layout or (n >> 9) differs from
mddev->new_chunk_sectors, respectively.

Comparing against mddev->new_layout and mddev->new_chunk_sectors rather
than the active layout and chunk_sectors preserves reverting a staged
reshape parameter back to the active value on personalities that support
staged reshapes. Placing the new guards in raid1_reshape() after checking
chunk_sectors, layout, and level ensures invalid change requests still
reset the new_* fields and return -EINVAL even during recovery.

Fixes: 50ac168a6e0a ("md: merge reconfig and check_reshape methods.")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+cca8e7b69dbd337f4e89@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cca8e7b69dbd337f4e89
Link: https://syzkaller.appspot.com/ai_job?id=8108b35c-6a03-4a48-96e3-e5220c5bdca5
To: <linux-raid@vger.kernel.org>
To: "Song Liu" <song@kernel.org>
To: "Yu Kuai" <yukuai@fygo.io>
To: "NeilBrown" <neilb@suse.de>
Cc: "Li Nan" <magiclinan@didiglobal.com>
Cc: "Xiao Ni" <xiao@kernel.org>

---
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..b019d6153 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -4396,7 +4396,7 @@ layout_store(struct mddev *mddev, const char *buf, size_t len)
 			err = -EBUSY;
 		else if (!md_is_rdwr(mddev))
 			err = -EROFS;
-		else {
+		else if (n != mddev->new_layout) {
 			mddev->new_layout = n;
 			err = mddev->pers->check_reshape(mddev);
 			if (err)
@@ -4509,7 +4509,7 @@ chunk_size_store(struct mddev *mddev, const char *buf, size_t len)
 			err = -EBUSY;
 		else if (!md_is_rdwr(mddev))
 			err = -EROFS;
-		else {
+		else if ((n >> 9) != mddev->new_chunk_sectors) {
 			mddev->new_chunk_sectors = n >> 9;
 			err = mddev->pers->check_reshape(mddev);
 			if (err)
diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 894efb50c..71fe79ec3 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -3313,6 +3313,13 @@ static int raid1_reshape(struct mddev *mddev)
 		return -EINVAL;
 	}
 
+	if (mddev->delta_disks == 0)
+		return 0;
+
+	if (test_bit(MD_RECOVERY_RUNNING, &mddev->recovery) ||
+	    test_bit(MD_RESYNCING_REMOTE, &mddev->recovery))
+		return -EBUSY;
+
 	if (!mddev_is_clustered(mddev))
 		md_allow_write(mddev);
 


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
