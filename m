Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332108;
	b=Eubo7LEfmWpEg66SZPxf8BZ6qxl8Cg1zFmGaV2kpEKRUVTIweEidzNEzQEOoSHhwPGDc
	 LCuoAxDxPfoQT5Yx8qTMOTkOCkh0IecH8a9/bCOxrRA3+cKgc9+HjSERGq7Ibn/0venUu
	 Ckx6oLE+DzWY1n3X8DFZjRWtdwFflcQGCnUycwT8QGfb91EU+8cmszAiv43eOBoc6d+GT
	 5SCLVtY2V4qw5/kYKnQIM+Df3zxbgghiRT3xYwD5h9TTK/rZsWCKy/yeSS8lzkUjpnJ8M
	 8Mja+nMtytVfgVPR8inBcLf2JTkuT61zDPt1aDEI2cUfSQ8EUXwogElcOPdw0AR6Vwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Dj6/IAbWLErdHoipjy6OY+lXkIR+z8e3+ZhNgiU8efM=;
	b=tUZJm8ReNCtGBNAk4IGiHUwTONcHY/LTfcTdwKE9FhNuOVFdmSWa+Ts5+dK/E/AQrVzy
	 Fb8dcSysgr+Jn8CbTKBYWGiN7G/ddX30aONP+Hq7J2vQmJBy08K4CI2DUIImkdlA4Qnq0
	 P38kQLoluiAAoucIkKj5hjrfUYA/6WKwdCgBUNka23NQ77/RT+8Avo2Pe48jXxneoZx9n
	 wuWAnBXRPdbzWiNzYIkjwINIYXalT20WyiAAmKvIKkYVC0ovIJveXIp7/yCp4/wW9D7cV
	 5c2okEOzkNRbXqBZxlCV9RCviNxRY8c1pwiVLuFB15OYgGjHpC8fGsNageqF8/qim3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICZWCxRN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A3BA6606A322
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 21:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICZWCxRN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4C81C1F000CE;
	Thu,  3 Dec 2026 21:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332108;
	bh=Dj6/IAbWLErdHoipjy6OY+lXkIR+z8e3+ZhNgiU8efM=;
	h=From:To:Cc:Subject:Date;
	b=ICZWCxRNpmwY6iLICxOKFuwRq2AOpZQLnE4vpV+HGEsX/x5VT47m14d4Rt43vlPd6
	 cGcZQPG+GA46usNSVTvbWE3Z2Qwo7pN16KqvFB1S1zzlNvM78Fw18UGmhNKc+QX6gF
	 OlpjufYyShld0dqZdd4FOaDWUbhoZ6JMDAK/9owg2Xr+125Ws9ZVFz5EFYYeeDPuGO
	 irWHim4NU9cvsRctdDYHh2juXl9lCAembQx+V7SFfBMcnFMec0a5oZbIYAUmOqPKpO
	 CrySCHu0PKlJyG/KScyys+bTjLXBaCcCCa5jV33CXOjncwsT46Q71gfRPmoddOrjCl
	 ljUSM08jfav1A==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] block: make blkdev_fallocate() and range ioctls killable
Message-ID: <6118a678-b89e-435e-a088-c9eefc9b531f@mail.kernel.org>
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
Date: Thu,  3 Dec 2026 21:08:28 +0000 (UTC)

When blkdev_fallocate() zeroes a large range on a block device, it holds
inode->i_rwsem and mapping->invalidate_lock across blkdev_issue_zeroout()
without passing BLKDEV_ZERO_KILLABLE. As a result, a long-running zeroout
operation cannot be aborted by a fatal signal, and any concurrent callers
of blkdev_fallocate() or block range ioctls that acquire inode_lock() and
filemap_invalidate_lock() sleep uninterruptibly in
rwsem_down_write_slowpath(), ignoring pending fatal signals and triggering
hung-task warnings ("INFO: task ... blocked for more than 143 seconds").

Add filemap_invalidate_lock_killable() using down_write_killable() and
convert blkdev_fallocate(), blk_ioctl_discard(), blk_ioctl_secure_erase(),
blk_ioctl_zeroout(), and blkdev_reset_zone() to acquire both locks via
inode_lock_killable() and filemap_invalidate_lock_killable() after
validating arguments. Pass BLKDEV_ZERO_KILLABLE for all supported modes in
blkdev_fallocate(), and return -EINTR from blkdev_issue_write_zeroes(),
blkdev_issue_zero_pages(), and blk_ioctl_discard() when a fatal signal is
already pending before any bio is allocated so aborted operations do not
report success.

Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+39b75c02b8be0a061bfc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=39b75c02b8be0a061bfc
Link: https://syzkaller.appspot.com/ai_job?id=cae55204-0810-4eaa-a7d6-a0699a3da9b2
To: "Jens Axboe" <axboe@kernel.dk>
To: "Christian Brauner" <brauner@kernel.org>
To: "Damien Le Moal" <dlemoal@kernel.org>
To: <linux-block@vger.kernel.org>
To: <linux-fsdevel@vger.kernel.org>
To: "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>

---
diff --git a/block/blk-lib.c b/block/blk-lib.c
index e98aa4837..0f1692af2 100644
--- a/block/blk-lib.c
+++ b/block/blk-lib.c
@@ -157,6 +157,9 @@ static int blkdev_issue_write_zeroes(struct block_device *bdev, sector_t sector,
 	if (bio) {
 		ret = bio_submit_or_kill(bio, flags);
 		bio_put(bio);
+	} else if ((flags & BLKDEV_ZERO_KILLABLE) &&
+		   fatal_signal_pending(current)) {
+		ret = -EINTR;
 	}
 	blk_finish_plug(&plug);
 
@@ -232,6 +235,9 @@ static int blkdev_issue_zero_pages(struct block_device *bdev, sector_t sector,
 	if (bio) {
 		ret = bio_submit_or_kill(bio, flags);
 		bio_put(bio);
+	} else if ((flags & BLKDEV_ZERO_KILLABLE) &&
+		   fatal_signal_pending(current)) {
+		ret = -EINTR;
 	}
 	blk_finish_plug(&plug);
 
diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index 4c5889296..42a7e33b3 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -541,18 +541,22 @@ static int blkdev_reset_zone(struct block_device *bdev, blk_mode_t mode,
 			     struct blk_zone_range *zrange)
 {
 	loff_t start, end;
-	int ret = -EINVAL;
+	int ret;
 
-	inode_lock(bdev->bd_mapping->host);
-	filemap_invalidate_lock(bdev->bd_mapping);
 	if (zrange->sector + zrange->nr_sectors <= zrange->sector ||
 	    zrange->sector + zrange->nr_sectors > get_capacity(bdev->bd_disk))
-		/* Out of range */
-		goto out_unlock;
+		return -EINVAL;
 
 	start = zrange->sector << SECTOR_SHIFT;
 	end = ((zrange->sector + zrange->nr_sectors) << SECTOR_SHIFT) - 1;
 
+	ret = inode_lock_killable(bdev->bd_mapping->host);
+	if (ret)
+		return ret;
+	ret = filemap_invalidate_lock_killable(bdev->bd_mapping);
+	if (ret)
+		goto out_inode_unlock;
+
 	ret = truncate_bdev_range(bdev, mode, start, end);
 	if (ret)
 		goto out_unlock;
@@ -561,6 +565,7 @@ static int blkdev_reset_zone(struct block_device *bdev, blk_mode_t mode,
 			       zrange->nr_sectors);
 out_unlock:
 	filemap_invalidate_unlock(bdev->bd_mapping);
+out_inode_unlock:
 	inode_unlock(bdev->bd_mapping->host);
 	return ret;
 }
diff --git a/block/fops.c b/block/fops.c
index 084379778..8e718fbc4 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -957,25 +957,28 @@ static long blkdev_fallocate(struct file *file, int mode, loff_t start,
 	if ((start | len) & (bdev_logical_block_size(bdev) - 1))
 		return -EINVAL;
 
-	inode_lock(inode);
-	filemap_invalidate_lock(inode->i_mapping);
-
 	switch (mode) {
 	case FALLOC_FL_ZERO_RANGE:
 	case FALLOC_FL_ZERO_RANGE | FALLOC_FL_KEEP_SIZE:
-		flags = BLKDEV_ZERO_NOUNMAP;
+		flags = BLKDEV_ZERO_NOUNMAP | BLKDEV_ZERO_KILLABLE;
 		break;
 	case FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE:
-		flags = BLKDEV_ZERO_NOFALLBACK;
+		flags = BLKDEV_ZERO_NOFALLBACK | BLKDEV_ZERO_KILLABLE;
 		break;
 	case FALLOC_FL_WRITE_ZEROES:
-		flags = 0;
+		flags = BLKDEV_ZERO_KILLABLE;
 		break;
 	default:
-		error = -EOPNOTSUPP;
-		goto fail;
+		return -EOPNOTSUPP;
 	}
 
+	error = inode_lock_killable(inode);
+	if (error)
+		return error;
+	error = filemap_invalidate_lock_killable(inode->i_mapping);
+	if (error)
+		goto fail_inode_unlock;
+
 	/*
 	 * Invalidate the page cache, including dirty pages, for valid
 	 * de-allocate mode calls to fallocate().
@@ -988,6 +991,7 @@ static long blkdev_fallocate(struct file *file, int mode, loff_t start,
 				     len >> SECTOR_SHIFT, GFP_KERNEL, flags);
  fail:
 	filemap_invalidate_unlock(inode->i_mapping);
+ fail_inode_unlock:
 	inode_unlock(inode);
 	return error;
 }
diff --git a/block/ioctl.c b/block/ioctl.c
index 96da0c878..2b66a7ffe 100644
--- a/block/ioctl.c
+++ b/block/ioctl.c
@@ -144,8 +144,12 @@ static int blk_ioctl_discard(struct block_device *bdev, blk_mode_t mode,
 	if (err)
 		return err;
 
-	inode_lock(bdev->bd_mapping->host);
-	filemap_invalidate_lock(bdev->bd_mapping);
+	err = inode_lock_killable(bdev->bd_mapping->host);
+	if (err)
+		return err;
+	err = filemap_invalidate_lock_killable(bdev->bd_mapping);
+	if (err)
+		goto fail_inode_unlock;
 	err = truncate_bdev_range(bdev, mode, start, start + len - 1);
 	if (err)
 		goto fail;
@@ -166,10 +170,13 @@ static int blk_ioctl_discard(struct block_device *bdev, blk_mode_t mode,
 		if (err == -EOPNOTSUPP)
 			err = 0;
 		bio_put(prev);
+	} else if (fatal_signal_pending(current)) {
+		err = -EINTR;
 	}
 	blk_finish_plug(&plug);
 fail:
 	filemap_invalidate_unlock(bdev->bd_mapping);
+fail_inode_unlock:
 	inode_unlock(bdev->bd_mapping->host);
 	return err;
 }
@@ -193,13 +200,18 @@ static int blk_ioctl_secure_erase(struct block_device *bdev, blk_mode_t mode,
 	if (err)
 		return err;
 
-	inode_lock(bdev->bd_mapping->host);
-	filemap_invalidate_lock(bdev->bd_mapping);
+	err = inode_lock_killable(bdev->bd_mapping->host);
+	if (err)
+		return err;
+	err = filemap_invalidate_lock_killable(bdev->bd_mapping);
+	if (err)
+		goto fail_inode_unlock;
 	err = truncate_bdev_range(bdev, mode, start, start + len - 1);
 	if (!err)
 		err = blkdev_issue_secure_erase(bdev, start >> 9, len >> 9,
 						GFP_KERNEL);
 	filemap_invalidate_unlock(bdev->bd_mapping);
+fail_inode_unlock:
 	inode_unlock(bdev->bd_mapping->host);
 	return err;
 }
@@ -232,8 +244,12 @@ static int blk_ioctl_zeroout(struct block_device *bdev, blk_mode_t mode,
 		return -EINVAL;
 
 	/* Invalidate the page cache, including dirty pages */
-	inode_lock(bdev->bd_mapping->host);
-	filemap_invalidate_lock(bdev->bd_mapping);
+	err = inode_lock_killable(bdev->bd_mapping->host);
+	if (err)
+		return err;
+	err = filemap_invalidate_lock_killable(bdev->bd_mapping);
+	if (err)
+		goto fail_inode_unlock;
 	err = truncate_bdev_range(bdev, mode, start, end);
 	if (err)
 		goto fail;
@@ -243,6 +259,7 @@ static int blk_ioctl_zeroout(struct block_device *bdev, blk_mode_t mode,
 
 fail:
 	filemap_invalidate_unlock(bdev->bd_mapping);
+fail_inode_unlock:
 	inode_unlock(bdev->bd_mapping->host);
 	return err;
 }
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100ab..d0706957c 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1082,6 +1082,12 @@ static inline void filemap_invalidate_lock(struct address_space *mapping)
 	down_write(&mapping->invalidate_lock);
 }
 
+static inline __must_check int filemap_invalidate_lock_killable(
+						struct address_space *mapping)
+{
+	return down_write_killable(&mapping->invalidate_lock);
+}
+
 static inline void filemap_invalidate_unlock(struct address_space *mapping)
 {
 	up_write(&mapping->invalidate_lock);


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
