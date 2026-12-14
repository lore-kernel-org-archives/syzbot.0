Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271975;
	b=wHNdUxjyyf7Opsj1ceYTMVuhULNaHkp3OqSSHedZBbmqaJFEPITtN7SjVWU6MkvITdJ2
	 7wWDCih3PUxU7hiJyN+4ExoWoohUv8eSKmb16EchvOZOndTqjpZVlXNA+i6crXXfx6lak
	 d4t8ekRYtQ9R3egAE+Kq+s/2V8omW/grF9u55SRd9dSxdWjB0vcW3bqyMlLhGNhzHk3IV
	 AY+RltjGhE8syoFa8UmrDk1xt4S+kXl5rgEuERox//InJTFy8y+l9YLxh8GmkbTGyC8sP
	 GFYPsfoKf7+gS5/MjnZEXRgo4wnr2mpulFP6nw23MKQfYsYCB5P/NOss7BHJPBYJ06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=pFbCC9b4hNyaqfaME1F04m6ExDQGNiUm4vrYdjpxPag=;
	b=iP+r/E67O3lyWfTGqRvzQZqUuE+Yz7lT6teuRs0Igi6oon2YwCfLzoXK4adVnFzSyec/
	 lnX5ArCyvX2Ph87qdtZtvuhY9TNQdRjV8xntpjsPrBOS1MEpYyfxJY46/17DsQsTRuIgX
	 cTwxAeEBbvlwbpXP8Y+leoZtVI/ehul8xdPzckYiCSdFOCX8t/iGk7acVxv7O09GPdnu6
	 CAchtdJ/9OI0FRq7XGDYxeTlrByJ7aWPFjBHWZgSymST/3PsRaQZuM2kncRd/wNI4G6km
	 mC6J2qqSGO8y88NOumqS7pJjrUyNmU9lurUbPKWBZ7nJFHrpKtnaLFMyAmSGYBSG/vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnbbY9SP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 99A42606A32C
	for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 18:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnbbY9SP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5C3241F01564;
	Mon, 14 Dec 2026 18:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271975;
	bh=pFbCC9b4hNyaqfaME1F04m6ExDQGNiUm4vrYdjpxPag=;
	h=From:To:Cc:Subject:Date;
	b=NnbbY9SPzliiDiENTrg4kTtg9ama1CpCcDTbIBfXLb0agq4QsM5IojUIAM4qsO+3i
	 Ll8VvIHUuV3hOrXzW9DDRFk7RTH5G9kLL9rKWcQyQxdSqqWvjpbS7EL7ewgK61JbLm
	 KkcC1N5wxbrG531JKvsWI2gxSQkV3A2Mc6oNGSdkJ5lj/BgM0o/iOSQ+oiKHK5fUyI
	 SMedtY5qm1uyUnUazEQhyi0XXnqUJHtO1i+VRBqxLWrnvvxpqjc3+aJLvXtOywnaMT
	 +p6Z3jW4KG6lj/G6wgldTbtDtQqJ9NrXTLc9XcIW7DUYJ5szH0zu0tWFo7XZ46wytm
	 d19SZFgCB8bWg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] btrfs: validate block group accounting and global reserve stealing
Message-ID: <3962c050-68a2-4d46-b638-c72d867dc639@mail.kernel.org>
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
Date: Mon, 14 Dec 2026 18:12:55 +0000 (UTC)

In btrfs_unlink(), a transaction can be started with a metadata reservation
even when no physical free blocks exist for tree-block allocations. When
btrfs_orphan_add() runs after btrfs_unlink_inode() has already modified the
filesystem tree, physical block exhaustion causes it to fail with -ENOSPC
and abort the transaction, triggering a WARNING in
btrfs_abort_transaction() because btrfs_abort_should_print_stack() treats
mid-transaction -ENOSPC as a bug.

This happens for two reasons. First, block group space accounting is
trusted without verification: read_one_block_group() does not check that
used, remap_bytes, and bytes_super fit within the block group length, and
load_extent_tree_free() and btrfs_load_free_space_tree() do not check that
the extent tree or free space tree matches the block group's accounted
space. On a corrupted filesystem where a block group reports more free
space than exists on disk, transaction reservations succeed, and later
caching loads only the actual free space and hits -ENOSPC instead of
failing with -EIO. Second, steal_from_global_rsv() (as well as the direct
btrfs_block_rsv_migrate() fallback in btrfs_subvolume_reserve_metadata())
allows stealing from global_block_rsv without checking whether
space_info->total_bytes actually has enough space to back non-global usage
plus the requested bytes, which can grant unbacked reservations when
global_block_rsv is over-committed.

Validate block group space accounting at mount time and during free space
caching. In read_one_block_group(), verify that bytes_super, used, and
remap_bytes fit within the block group length, returning -EUCLEAN
otherwise. In load_extent_tree_free(), snapshot block_group->used, reject
extent or metadata items that overflow the block group, and verify that the
accumulated used bytes match the expected value. In
btrfs_load_free_space_tree(), enforce contiguous bitmaps and ordered
non-overlapping free space extents in load_free_space_bitmaps() and
load_free_space_extents(), and check that total free space equals
block_group->length minus used and remap_bytes (re-checking the committed
block group item from btrfs_block_group_root() when REMAP_TREE is enabled).
In caching_thread(), skip debug fragmentation and remove any partial free
space cache via btrfs_remove_free_space_cache() on error so
find_free_extent() observes BTRFS_CACHE_ERROR and returns -EIO instead of
-ENOSPC.

Ensure global reserve stealing only grants physically backed space. In
steal_from_global_rsv(), subtract global_rsv->reserved from
btrfs_space_info_used(space_info, true) and reject the steal if adding
ticket->bytes would exceed space_info->total_bytes. Also update
btrfs_subvolume_reserve_metadata() to pass BTRFS_RESERVE_FLUSH_ALL_STEAL to
btrfs_block_rsv_add() instead of calling btrfs_block_rsv_migrate() directly
so subvolume reservations go through the same check.

Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+d642f281e74973ad3cef@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d642f281e74973ad3cef
Link: https://syzkaller.appspot.com/ai_job?id=3eb45263-7fe0-44c9-8293-8d6c79549ae5
To: "David Sterba" <dsterba@suse.com>
To: <linux-btrfs@vger.kernel.org>
Cc: "Chris Mason" <mason@kernel.org>

---
diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 73bb8b322..b021f0932 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -755,6 +755,8 @@ static int load_extent_tree_free(struct btrfs_caching_control *caching_ctl)
 	BTRFS_PATH_AUTO_FREE(path);
 	struct extent_buffer *leaf;
 	struct btrfs_key key;
+	u64 expected_used;
+	u64 total_used = 0;
 	u64 total_found = 0;
 	u64 last = block_group->start;
 	u32 nritems;
@@ -765,6 +767,10 @@ static int load_extent_tree_free(struct btrfs_caching_control *caching_ctl)
 	if (!path)
 		return -ENOMEM;
 
+	spin_lock(&block_group->lock);
+	expected_used = block_group->used;
+	spin_unlock(&block_group->lock);
+
 	extent_root = btrfs_extent_root(fs_info, last);
 	if (unlikely(!extent_root)) {
 		btrfs_err(fs_info,
@@ -857,17 +863,33 @@ static int load_extent_tree_free(struct btrfs_caching_control *caching_ctl)
 		if (key.type == BTRFS_EXTENT_ITEM_KEY ||
 		    key.type == BTRFS_METADATA_ITEM_KEY) {
 			u64 space_added;
+			u64 extent_len = (key.type == BTRFS_METADATA_ITEM_KEY) ?
+					 fs_info->nodesize : key.offset;
+			u64 extent_end;
+
+			if (unlikely(check_add_overflow(key.objectid, extent_len, &extent_end) ||
+				     extent_end > block_group_end)) {
+				btrfs_err(fs_info,
+		"extent item (%llu %u %llu) overflows block group [%llu, %llu)",
+					  key.objectid, key.type, key.offset,
+					  block_group->start, block_group_end);
+				return -EUCLEAN;
+			}
+
+			total_used += extent_len;
+			if (unlikely(total_used > expected_used)) {
+				btrfs_err(fs_info,
+		"block group %llu used bytes mismatch: extent items total at least %llu, expected %llu",
+					  block_group->start, total_used, expected_used);
+				return -EUCLEAN;
+			}
 
 			ret = btrfs_add_new_free_space(block_group, last,
 						       key.objectid, &space_added);
 			if (ret)
 				return ret;
 			total_found += space_added;
-			if (key.type == BTRFS_METADATA_ITEM_KEY)
-				last = key.objectid +
-					fs_info->nodesize;
-			else
-				last = key.objectid + key.offset;
+			last = extent_end;
 
 			if (total_found > CACHING_CTL_WAKE_UP) {
 				total_found = 0;
@@ -880,6 +902,16 @@ static int load_extent_tree_free(struct btrfs_caching_control *caching_ctl)
 		path->slots[0]++;
 	}
 
+	if (last == (u64)-1)
+		return 0;
+
+	if (unlikely(total_used != expected_used)) {
+		btrfs_err(fs_info,
+		"block group %llu used bytes mismatch: extent items total %llu, expected %llu",
+			  block_group->start, total_used, expected_used);
+		return -EUCLEAN;
+	}
+
 	return btrfs_add_new_free_space(block_group, last, block_group_end, NULL);
 }
 
@@ -924,7 +956,7 @@ static noinline void caching_thread(struct btrfs_work *work)
 	spin_unlock(&block_group->lock);
 
 #ifdef CONFIG_BTRFS_DEBUG
-	if (btrfs_should_fragment_free_space(block_group)) {
+	if (!ret && btrfs_should_fragment_free_space(block_group)) {
 		u64 bytes_used;
 
 		spin_lock(&block_group->space_info->lock);
@@ -938,6 +970,8 @@ static noinline void caching_thread(struct btrfs_work *work)
 #endif
 
 	up_read(&fs_info->commit_root_sem);
+	if (ret)
+		btrfs_remove_free_space_cache(block_group);
 	btrfs_free_excluded_extents(block_group);
 	mutex_unlock(&caching_ctl->mutex);
 
@@ -1061,7 +1095,7 @@ static void clear_incompat_bg_bits(struct btrfs_fs_info *fs_info, u64 flags)
 	}
 }
 
-static struct btrfs_root *btrfs_block_group_root(struct btrfs_fs_info *fs_info)
+struct btrfs_root *btrfs_block_group_root(struct btrfs_fs_info *fs_info)
 {
 	if (btrfs_fs_compat_ro(fs_info, BLOCK_GROUP_TREE))
 		return fs_info->block_group_root;
@@ -2553,6 +2587,18 @@ static int read_one_block_group(struct btrfs_fs_info *info,
 		goto error;
 	}
 
+	if (unlikely(cache->bytes_super > cache->length ||
+		     cache->used > cache->length - cache->bytes_super ||
+		     cache->remap_bytes > cache->length - cache->bytes_super - cache->used)) {
+		btrfs_err(info,
+	"block group %llu len %llu has invalid space accounting: used %llu remap_bytes %llu bytes_super %llu",
+			  cache->start, cache->length, cache->used,
+			  cache->remap_bytes, cache->bytes_super);
+		btrfs_free_excluded_extents(cache);
+		ret = -EUCLEAN;
+		goto error;
+	}
+
 	/*
 	 * For zoned filesystem, space after the allocation offset is the only
 	 * free space for a block group. So, we don't need any caching work.
diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index d567ed822..cba267628 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -345,6 +345,7 @@ void btrfs_reclaim_block_groups(struct btrfs_fs_info *fs_info, unsigned int limi
 void btrfs_reclaim_bgs_work(struct work_struct *work);
 void btrfs_reclaim_bgs(struct btrfs_fs_info *fs_info);
 void btrfs_mark_bg_to_reclaim(struct btrfs_block_group *bg);
+struct btrfs_root *btrfs_block_group_root(struct btrfs_fs_info *fs_info);
 int btrfs_read_block_groups(struct btrfs_fs_info *info);
 struct btrfs_block_group *btrfs_make_block_group(struct btrfs_trans_handle *trans,
 						 struct btrfs_space_info *space_info,
diff --git a/fs/btrfs/free-space-tree.c b/fs/btrfs/free-space-tree.c
index b7a4a6ade..76dffbddf 100644
--- a/fs/btrfs/free-space-tree.c
+++ b/fs/btrfs/free-space-tree.c
@@ -1579,7 +1579,8 @@ static int validate_free_space_key(struct btrfs_block_group *block_group,
 
 static int load_free_space_bitmaps(struct btrfs_caching_control *caching_ctl,
 				   struct btrfs_path *path,
-				   u32 expected_extent_count)
+				   u32 expected_extent_count,
+				   u64 *total_free_ret)
 {
 	struct btrfs_block_group *block_group = caching_ctl->block_group;
 	struct btrfs_fs_info *fs_info = block_group->fs_info;
@@ -1589,8 +1590,10 @@ static int load_free_space_bitmaps(struct btrfs_caching_control *caching_ctl,
 	/* Initialize to silence GCC. */
 	u64 extent_start = 0;
 	const u64 end = btrfs_block_group_end(block_group);
+	u64 prev_end = block_group->start;
 	u64 offset;
 	u64 total_found = 0;
+	u64 total_free = 0;
 	u32 extent_count = 0;
 	int ret;
 
@@ -1612,6 +1615,15 @@ static int load_free_space_bitmaps(struct btrfs_caching_control *caching_ctl,
 		if (unlikely(ret))
 			return ret;
 
+		if (unlikely(key.objectid != prev_end)) {
+			btrfs_err(fs_info,
+		"block group %llu has non-contiguous free space bitmap (%llu %u %llu), expected %llu",
+				  block_group->start, key.objectid, key.type,
+				  key.offset, prev_end);
+			return -EUCLEAN;
+		}
+		prev_end = key.objectid + key.offset;
+
 		offset = key.objectid;
 		while (offset < key.objectid + key.offset) {
 			bool bit_set;
@@ -1622,6 +1634,7 @@ static int load_free_space_bitmaps(struct btrfs_caching_control *caching_ctl,
 			} else if (prev_bit_set && !bit_set) {
 				u64 space_added;
 
+				total_free += offset - extent_start;
 				ret = btrfs_add_new_free_space(block_group,
 							       extent_start,
 							       offset,
@@ -1639,7 +1652,15 @@ static int load_free_space_bitmaps(struct btrfs_caching_control *caching_ctl,
 			offset += fs_info->sectorsize;
 		}
 	}
+	if (unlikely(prev_end != end)) {
+		btrfs_err(fs_info,
+		"block group %llu has truncated free space bitmaps: end %llu, expected %llu",
+			  block_group->start, prev_end, end);
+		return -EUCLEAN;
+	}
+
 	if (prev_bit_set) {
+		total_free += end - extent_start;
 		ret = btrfs_add_new_free_space(block_group, extent_start, end, NULL);
 		if (ret)
 			return ret;
@@ -1655,18 +1676,22 @@ static int load_free_space_bitmaps(struct btrfs_caching_control *caching_ctl,
 		return -EIO;
 	}
 
+	*total_free_ret = total_free;
 	return 0;
 }
 
 static int load_free_space_extents(struct btrfs_caching_control *caching_ctl,
 				   struct btrfs_path *path,
-				   u32 expected_extent_count)
+				   u32 expected_extent_count,
+				   u64 *total_free_ret)
 {
 	struct btrfs_block_group *block_group = caching_ctl->block_group;
 	struct btrfs_fs_info *fs_info = block_group->fs_info;
 	struct btrfs_root *root;
 	struct btrfs_key key;
+	u64 prev_end = block_group->start;
 	u64 total_found = 0;
+	u64 total_free = 0;
 	u32 extent_count = 0;
 	int ret;
 
@@ -1690,6 +1715,16 @@ static int load_free_space_extents(struct btrfs_caching_control *caching_ctl,
 		if (unlikely(ret))
 			return ret;
 
+		if (unlikely(key.objectid < prev_end)) {
+			btrfs_err(fs_info,
+		"block group %llu has overlapping or out-of-order free space extent (%llu %u %llu), prev_end %llu",
+				  block_group->start, key.objectid, key.type,
+				  key.offset, prev_end);
+			return -EUCLEAN;
+		}
+		prev_end = key.objectid + key.offset;
+		total_free += key.offset;
+
 		ret = btrfs_add_new_free_space(block_group, key.objectid,
 					       key.objectid + key.offset,
 					       &space_added);
@@ -1712,22 +1747,30 @@ static int load_free_space_extents(struct btrfs_caching_control *caching_ctl,
 		return -EIO;
 	}
 
+	*total_free_ret = total_free;
 	return 0;
 }
 
 int btrfs_load_free_space_tree(struct btrfs_caching_control *caching_ctl)
 {
-	struct btrfs_block_group *block_group;
+	struct btrfs_block_group *block_group = caching_ctl->block_group;
+	struct btrfs_fs_info *fs_info = block_group->fs_info;
 	struct btrfs_free_space_info *info;
 	BTRFS_PATH_AUTO_FREE(path);
 	u32 extent_count, flags;
-
-	block_group = caching_ctl->block_group;
+	u64 used, remap_bytes;
+	u64 expected_free = 0, total_free;
+	int ret;
 
 	path = btrfs_alloc_path();
 	if (!path)
 		return -ENOMEM;
 
+	spin_lock(&block_group->lock);
+	used = block_group->used;
+	remap_bytes = block_group->remap_bytes;
+	spin_unlock(&block_group->lock);
+
 	/*
 	 * Just like caching_thread() doesn't want to deadlock on the extent
 	 * tree, we don't want to deadlock on the free space tree.
@@ -1749,9 +1792,75 @@ int btrfs_load_free_space_tree(struct btrfs_caching_control *caching_ctl)
 	 * there.
 	 */
 	if (flags & BTRFS_FREE_SPACE_USING_BITMAPS)
-		return load_free_space_bitmaps(caching_ctl, path, extent_count);
+		ret = load_free_space_bitmaps(caching_ctl, path, extent_count,
+					      &total_free);
 	else
-		return load_free_space_extents(caching_ctl, path, extent_count);
+		ret = load_free_space_extents(caching_ctl, path, extent_count,
+					      &total_free);
+	if (ret < 0)
+		return ret;
+
+	if (used <= block_group->length &&
+	    remap_bytes <= block_group->length - used) {
+		expected_free = block_group->length - used - remap_bytes;
+		if (likely(total_free == expected_free))
+			return 0;
+	}
+
+	if (btrfs_fs_incompat(fs_info, REMAP_TREE)) {
+		struct btrfs_root *bg_root = btrfs_block_group_root(fs_info);
+		struct btrfs_key key = {
+			.objectid = block_group->start,
+			.type = BTRFS_BLOCK_GROUP_ITEM_KEY,
+			.offset = block_group->length,
+		};
+		struct btrfs_block_group_item_v2 bgi;
+
+		if (unlikely(!bg_root)) {
+			btrfs_err(fs_info,
+				  "missing block group root for %llu",
+				  block_group->start);
+			return -EUCLEAN;
+		}
+
+		btrfs_release_path(path);
+		path->skip_locking = true;
+		path->search_commit_root = true;
+		path->reada = READA_NONE;
+
+		ret = btrfs_search_slot(NULL, bg_root, &key, path, 0, 0);
+		if (ret < 0)
+			return ret;
+		if (ret > 0) {
+			btrfs_err(fs_info,
+				  "missing block group item for %llu len %llu",
+				  block_group->start, block_group->length);
+			return -EUCLEAN;
+		}
+		read_extent_buffer(path->nodes[0], &bgi,
+				   btrfs_item_ptr_offset(path->nodes[0],
+							 path->slots[0]),
+				   sizeof(bgi));
+		used = btrfs_stack_block_group_v2_used(&bgi);
+		remap_bytes = btrfs_stack_block_group_v2_remap_bytes(&bgi);
+		if (unlikely(used > block_group->length ||
+			     remap_bytes > block_group->length - used)) {
+			btrfs_err(fs_info,
+		"block group %llu len %llu has invalid space accounting: used %llu remap_bytes %llu",
+				  block_group->start, block_group->length,
+				  used, remap_bytes);
+			return -EUCLEAN;
+		}
+		expected_free = block_group->length - used - remap_bytes;
+		if (likely(total_free == expected_free))
+			return 0;
+	}
+
+	btrfs_err(fs_info,
+		"block group %llu free space mismatch: tree total %llu, expected %llu (length %llu used %llu remap_bytes %llu)",
+		  block_group->start, total_free, expected_free,
+		  block_group->length, used, remap_bytes);
+	return -EUCLEAN;
 }
 
 static int delete_orphan_free_space_entries(struct btrfs_root *fst_root,
diff --git a/fs/btrfs/root-tree.c b/fs/btrfs/root-tree.c
index 524210671..c4048f7ed 100644
--- a/fs/btrfs/root-tree.c
+++ b/fs/btrfs/root-tree.c
@@ -491,11 +491,12 @@ int btrfs_subvolume_reserve_metadata(struct btrfs_root *root,
 				     struct btrfs_block_rsv *rsv, int items,
 				     bool use_global_rsv)
 {
+	const enum btrfs_reserve_flush_enum flush = use_global_rsv ?
+		BTRFS_RESERVE_FLUSH_ALL_STEAL : BTRFS_RESERVE_FLUSH_ALL;
 	u64 qgroup_num_bytes = 0;
 	u64 num_bytes;
 	int ret;
 	struct btrfs_fs_info *fs_info = root->fs_info;
-	struct btrfs_block_rsv *global_rsv = &fs_info->global_block_rsv;
 
 	if (btrfs_qgroup_enabled(fs_info)) {
 		/* One for parent inode, two for dir entries */
@@ -510,10 +511,7 @@ int btrfs_subvolume_reserve_metadata(struct btrfs_root *root,
 	num_bytes = btrfs_calc_insert_metadata_size(fs_info, items);
 	rsv->space_info = btrfs_find_space_info(fs_info,
 					    BTRFS_BLOCK_GROUP_METADATA);
-	ret = btrfs_block_rsv_add(rsv, num_bytes, BTRFS_RESERVE_FLUSH_ALL);
-
-	if (ret == -ENOSPC && use_global_rsv)
-		ret = btrfs_block_rsv_migrate(global_rsv, rsv, num_bytes, true);
+	ret = btrfs_block_rsv_add(rsv, num_bytes, flush);
 
 	if (ret && qgroup_num_bytes)
 		btrfs_qgroup_free_meta_prealloc(root, qgroup_num_bytes);
diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 82d4ac418..c1eff5408 100644
--- a/fs/btrfs/space-info.c
+++ b/fs/btrfs/space-info.c
@@ -1099,6 +1099,7 @@ static bool steal_from_global_rsv(struct btrfs_space_info *space_info,
 	struct btrfs_fs_info *fs_info = space_info->fs_info;
 	struct btrfs_block_rsv *global_rsv = &fs_info->global_block_rsv;
 	u64 min_bytes;
+	u64 used;
 
 	lockdep_assert_held(&space_info->lock);
 
@@ -1114,6 +1115,13 @@ static bool steal_from_global_rsv(struct btrfs_space_info *space_info,
 		spin_unlock(&global_rsv->lock);
 		return false;
 	}
+	used = btrfs_space_info_used(space_info, true);
+	ASSERT(used >= global_rsv->reserved);
+	used -= min(used, global_rsv->reserved);
+	if (used + ticket->bytes > space_info->total_bytes) {
+		spin_unlock(&global_rsv->lock);
+		return false;
+	}
 	global_rsv->reserved -= ticket->bytes;
 	if (global_rsv->reserved < global_rsv->size)
 		global_rsv->full = false;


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
