Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180167;
	b=3vdK2QBIJMCtmN9+wnF8lBIxmGtTmeUb9q+mqMwhthjSVGXWB9eSIvQm0ao1kFMtQjr4
	 8L2FRaCxHEJkPoENJafU4JzEKnd8yAPEATubsWULbIG2q6B3+oxg0q1EiVp/mRVCFFe7o
	 w+OJ7aSEsrW4qcmUeRZtvXd2DoIIcY+9ucFgHhabM2yNG1H38J3jjDPNfiH6HDRJ/qa2m
	 gldt0DhzTQxsHeBIV/+NfwCgZIxIBOG6Dy/WQaFw3hAb6PzxxUyDDpLYAfJTvWOP/5SHd
	 CRjMOHYLKJbIhcEN6adC6HdftLXs+hp9UJMY/SWV8EsCALDaAIVgUxOH+P401xTEpBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=pthwTR+UfvB/COudVeT/CDTAHrC3Fzx1MGtIWPN0ID8=;
	b=p03wUU4tardATceqqk65io51ML9F9TjJXO+gAP+TtYQ861SaiO3sdbhWjKMHcjvogQuU
	 0t9ScD4QjKJW5qDvt6Z7/vSiinErqzqhNo91UQAcyerbTl88PoikrNNys8MsP65SwFxLE
	 hn5ra9VduqowbBoBxCZKRZKvPV11/eHPb0jQu3DveNFaZqhY5cvnjDNa5f4u1xuXme8tt
	 utXNW1FxD0+hvd2SvzvX+wID/lx7Z39m08hiHFAToZzdmcF8RCaqnLETSbJZv1+67eCq8
	 urV+79gAEQz/Rr1WembZvCof+OjL85TjCeTKTzH+Plpt8FvDBiQsdepbETqqjuikixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i47IYiWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AD4A4606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 06:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i47IYiWL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1C70A1F000DA;
	Fri, 25 Dec 2026 06:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180167;
	bh=pthwTR+UfvB/COudVeT/CDTAHrC3Fzx1MGtIWPN0ID8=;
	h=From:To:Cc:Subject:Date;
	b=i47IYiWLl/yozc+OCFaZ39HNwhVi3dcYwgvh02308pxEI2ZBrtlC8//8cKBwZBC7F
	 MfpuCbw4o5AO1JeiI8PvsgNwUsrWDhs8shl7MrGs7eMLeps2TxIp0b93aGufvxBvaW
	 kv+zMPheHl43qw0xl6Ze3bgzcwGBUrHr21zgC/QPxFb0DZ0S4R/csCSZrZRevhtN9D
	 AJdF4u+7woEb9bx/p9b8TguT0z0l8j/3r+PM1AaVp5GI89a3ep10Y4JG4VIRau9fpA
	 k4iklfNKReVkWz1l3UesUEgyPjLGueS9advpGhF2bEFVYRMG0UlEhgp0Iw1jdh24S8
	 64h9f0JmkoV9Q==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] md: ensure reference rdev has a loaded superblock
Message-ID: <6f91c741-8967-4012-b925-129adcf84ebb@mail.kernel.org>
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
Date: Fri, 25 Dec 2026 06:29:27 +0000 (UTC)

new_dev_store() and the !mddev->raid_disks path in md_add_new_disk()
unconditionally pick the head entry of mddev->disks and pass it as refdev
to super_types[mddev->major_version].load_super() without checking
rdev->sb_loaded. However, devices imported with a negative super_format
(for example by md_add_new_disk() before the array is started or by
hot_add_disk() on a running array) have rdev->sb_page allocated via
alloc_page(GFP_KERNEL) without __GFP_ZERO and rdev->sb_loaded left at 0.
Because bind_rdev_to_array() prepends new entries to mddev->disks with
list_add_rcu(), such a device can sit at the head of the list even when
other member devices already have valid superblocks, or when no superblock
has been written yet (such as before starting the array, when
md_update_sb() skips updates on a read-only array, or before the md thread
updates the superblock after a hot-add).

When new_dev_store() later imports a device with a valid v0.90 superblock
on a persistent array and passes that unloaded head entry as refdev to
super_90_load(), super_90_load() reads uninitialized memory from
refdev->sb_page in md_uuid_equal() (and potentially md_sb_equal() and
md_event()), triggering a KMSAN uninit-value report in md_uuid_equal /
super_90_load. super_1_load() similarly dereferences refdev->sb_page
without verifying refdev->sb_loaded. Additionally, the !mddev->raid_disks
branch of md_add_new_disk() did not check mddev->persistent before entering
the superblock-based assembly path.

Add find_sb_loaded_rdev() (asserting mddev->reconfig_mutex is held) to scan
mddev->disks and return the first rdev with rdev->sb_loaded set, or NULL if
none exists. Update new_dev_store() and the !mddev->raid_disks branch of
md_add_new_disk() to select refdev with find_sb_loaded_rdev() and skip the
load_super() comparison call when it returns NULL. Also reject
non-persistent arrays with -EINVAL in the !mddev->raid_disks branch of
md_add_new_disk() before calling md_import_device(), since that path
expects a device with a superblock. Finally, add
WARN_ON_ONCE(!refdev->sb_loaded) guards in super_90_load() and
super_1_load() to return -EINVAL instead of dereferencing an uninitialized
refdev->sb_page.

This avoids reading uninitialized sb_page contents when an unloaded device
is at the head of mddev->disks, while still comparing against an
initialized member disk if one exists later in the list.

Fixes: 6d7ff7380b2e ("[PATCH] md: support adding new devices to md arrays via sysfs")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+caf7a1a7979f7aa988b8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=caf7a1a7979f7aa988b8
Link: https://syzkaller.appspot.com/ai_job?id=55d413c1-50c2-4640-bd65-f6ddd6b3d40d
To: <linux-raid@vger.kernel.org>
To: "Song Liu" <song@kernel.org>
To: "Yu Kuai" <yukuai@fygo.io>
To: "NeilBrown" <neilb@suse.de>
Cc: "Li Nan" <magiclinan@didiglobal.com>
Cc: "Xiao Ni" <xiao@kernel.org>

---
diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..bb9431166 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -1024,6 +1024,19 @@ static struct md_rdev *find_rdev(struct mddev *mddev, dev_t dev)
 	return NULL;
 }
 
+static struct md_rdev *find_sb_loaded_rdev(struct mddev *mddev)
+{
+	struct md_rdev *rdev;
+
+	lockdep_assert_held(&mddev->reconfig_mutex);
+
+	rdev_for_each(rdev, mddev)
+		if (rdev->sb_loaded)
+			return rdev;
+
+	return NULL;
+}
+
 struct md_rdev *md_find_rdev_rcu(struct mddev *mddev, dev_t dev)
 {
 	struct md_rdev *rdev;
@@ -1435,7 +1448,11 @@ static int super_90_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor
 			ret = 0;
 	} else {
 		__u64 ev1, ev2;
-		mdp_super_t *refsb = page_address(refdev->sb_page);
+		mdp_super_t *refsb;
+
+		if (WARN_ON_ONCE(!refdev->sb_loaded))
+			goto abort;
+		refsb = page_address(refdev->sb_page);
 		if (!md_uuid_equal(refsb, sb)) {
 			pr_warn("md: %pg has different UUID to %pg\n",
 				rdev->bdev, refdev->bdev);
@@ -1978,7 +1995,11 @@ static int super_1_load(struct md_rdev *rdev, struct md_rdev *refdev, int minor_
 			ret = 0;
 	} else {
 		__u64 ev1, ev2;
-		struct mdp_superblock_1 *refsb = page_address(refdev->sb_page);
+		struct mdp_superblock_1 *refsb;
+
+		if (WARN_ON_ONCE(!refdev->sb_loaded))
+			return -EINVAL;
+		refsb = page_address(refdev->sb_page);
 
 		if (memcmp(sb->set_uuid, refsb->set_uuid, 16) != 0 ||
 		    sb->level != refsb->level ||
@@ -4867,14 +4888,16 @@ new_dev_store(struct mddev *mddev, const char *buf, size_t len)
 	if (mddev->persistent) {
 		rdev = md_import_device(dev, mddev->major_version,
 					mddev->minor_version);
-		if (!IS_ERR(rdev) && !list_empty(&mddev->disks)) {
-			struct md_rdev *rdev0
-				= list_entry(mddev->disks.next,
-					     struct md_rdev, same_set);
-			err = super_types[mddev->major_version]
-				.load_super(rdev, rdev0, mddev->minor_version);
-			if (err < 0)
-				goto out;
+		if (!IS_ERR(rdev)) {
+			struct md_rdev *rdev0 = find_sb_loaded_rdev(mddev);
+
+			if (rdev0) {
+				err = super_types[mddev->major_version]
+					.load_super(rdev, rdev0,
+						    mddev->minor_version);
+				if (err < 0)
+					goto out;
+			}
 		}
 	} else if (mddev->external)
 		rdev = md_import_device(dev, -2, -1);
@@ -7532,17 +7555,20 @@ int md_add_new_disk(struct mddev *mddev, struct mdu_disk_info_s *info)
 
 	if (!mddev->raid_disks) {
 		int err;
+		struct md_rdev *rdev0;
+
 		/* expecting a device which has a superblock */
+		if (!mddev->persistent)
+			return -EINVAL;
+
 		rdev = md_import_device(dev, mddev->major_version, mddev->minor_version);
 		if (IS_ERR(rdev)) {
 			pr_warn("md: md_import_device returned %ld\n",
 				PTR_ERR(rdev));
 			return PTR_ERR(rdev);
 		}
-		if (!list_empty(&mddev->disks)) {
-			struct md_rdev *rdev0
-				= list_entry(mddev->disks.next,
-					     struct md_rdev, same_set);
+		rdev0 = find_sb_loaded_rdev(mddev);
+		if (rdev0) {
 			err = super_types[mddev->major_version]
 				.load_super(rdev, rdev0, mddev->minor_version);
 			if (err < 0) {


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
