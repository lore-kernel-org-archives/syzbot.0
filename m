Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586620;
	b=h5/vuzVP+WFT6t02p2p/9FP2awtTf/HRTGD0UlpCRHchYfQv+NhzDD3pAwsR+Gxn2Ba7
	 E86fIUq4I0tQKHIs1OZ0itbIuADj2riS09N3aU9gHYdcyD5Y6bP3VgwATY+BrVqC5MHPK
	 A7Xa6tGZoW+XdHPZTxD+DjUrkYennjHOUfdgYxFTwSgN89kkTcPKv6MthwD9xTqs+yO+V
	 XptxB567Gf8/GMebBnhP+Sf7Rs/G4J6cPsDF45VCxk9IfkHf6wNjT+YefQxWBlEe9aqzu
	 Knok1OgROapjqWItnmBgiL5DQx/dBuq5zMNYXqxyB92D+LHIwZqtBKV58Qm5eDq8D/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=7qiSx0eUqQzDoraxK/FqnLCLX4CDdZFtrGNqQbrmucY=;
	b=aUBbUCIZNHV29ADkRq71/GWdGKi1KN8rB4aYEaWLR07BLzPsZOBm5hXixLlumi64E2ki
	 rL+Zqfc2x2IyuPJdwkS4O8Oj3JqfFBpo0Yvlyt3x+e1QYBe0JyHy2eos0TWaiaiLQLRLl
	 9pNNSwS+qdtEd9ISqWZX97AGhiz32unGPzEuuJV48vUWpsdbYOGXn2aG2TPWDoDg6DEm0
	 u0JCYm5787AP/I8yV7gRJyeamT+zqbmkXvOy/kKWbXm/rhR86RFEoUrEnaY+Sz6DFj+gD
	 8Sbcq5/HJh5Bi1hoXxOoURlvOV3VTmpXBcFx5a9DEk2skxF7/vX00SQqmD0RGqmE15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khs328BW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4DAE3606A32D
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 09:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khs328BW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D32091F000D9;
	Fri, 18 Dec 2026 09:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586619;
	bh=7qiSx0eUqQzDoraxK/FqnLCLX4CDdZFtrGNqQbrmucY=;
	h=From:To:Cc:Subject:Date;
	b=Khs328BWORzRuFM1JrnFxS36Fn3OStNUVUf4PhDCsPZefXzV8q++AzPvKbC38posh
	 vJlM8GoKKohGU4ngaPKs46fOkZcSvwS7byJzeUZRZnmr6+P9hF+kB0pmgWqkb0de/V
	 3t/b5H00vIQ3+J5YbLNWaYPKO1CqFj+t1E/x/KGXsUypzXmuxuxdY+s4A3bw+ycLrO
	 kCrLD8IVrfIRYD2eurWiu1Ayh02YRpsDNXxIz+YcAsdiw6V9PJ1dM7Ii91qRi0SrpL
	 Bo03RKxLvd+57cHl2SspAw4/N9wN/7aPNhYu0QkXAIvQFzVVlD6304veTTtg+FUmmM
	 drVx1gNL3wWWQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] btrfs: verify device bytes_used matches dev extents at mount
Message-ID: <c52f388b-6ed9-4a32-8fc4-6edf4573bbe3@mail.kernel.org>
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
Date: Fri, 18 Dec 2026 09:36:59 +0000 (UTC)

At mount time, btrfs reads each device's bytes_used from its device item in
the chunk tree and only checks in check_dev_item() that it does not exceed
total_bytes. Although btrfs_verify_dev_extents() validates that device
extents in the device tree do not overlap and map one-to-one with chunk
stripes, it never checks that the sum of device extent lengths equals
bytes_used. On a corrupted image whose device item understates bytes_used
while device extents cover all physical space, free_chunk_space and
btrfs_update_per_profile_avail() overestimate unallocated device space.
That allows metadata reservations to overcommit beyond the real physical
capacity, so a subsequent tree block allocation inside a dirtied
transaction (such as inserting the inline extent in btrfs_symlink()) fails
with -ENOSPC and triggers a transaction abort WARNING via
btrfs_abort_should_print_stack().

Track the total verified extent length per btrfs_device in a new
verified_bytes_used field, initialized in fill_device_from_item() and
cleared across all active and seed devices at the start of
btrfs_verify_dev_extents(). In verify_one_dev_extent(), exit on unmapped
extents, guard the physical_offset + physical_len boundary check with
check_add_overflow(), and accumulate physical_len into
dev->verified_bytes_used; also skip over non-extent keys during the device
tree scan and release the path after the loop. Before calling
btrfs_update_per_profile_avail(), invoke verify_devices_bytes_used() to
compare bytes_used against verified_bytes_used for every device (including
seed devices, while skipping BTRFS_DEV_REPLACE_DEVID) and fail the mount
with -EUCLEAN on any mismatch.

Skipping BTRFS_DEV_REPLACE_DEVID is safe because a dev-replace target
device has no device item in the chunk tree and its bytes_used is populated
later by btrfs_init_dev_replace() from the already-verified source device.

Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+78ace53764f833cb2f8e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=78ace53764f833cb2f8e
Link: https://syzkaller.appspot.com/ai_job?id=db3a618f-7fcf-4654-b61d-7d7704e771b0
To: "David Sterba" <dsterba@suse.com>
To: <linux-btrfs@vger.kernel.org>
Cc: "Chris Mason" <mason@kernel.org>

---
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 919c74c90..2f5eb3856 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -7833,6 +7833,7 @@ static void fill_device_from_item(struct extent_buffer *leaf,
 	device->commit_total_bytes = device->disk_total_bytes;
 	device->bytes_used = btrfs_device_bytes_used(leaf, dev_item);
 	device->commit_bytes_used = device->bytes_used;
+	device->verified_bytes_used = 0;
 	device->type = btrfs_device_type(leaf, dev_item);
 	device->io_align = btrfs_device_io_align(leaf, dev_item);
 	device->io_width = btrfs_device_io_width(leaf, dev_item);
@@ -8670,6 +8671,21 @@ int btrfs_bg_type_to_factor(u64 flags)
 	return btrfs_raid_array[index].ncopies;
 }
 
+static void clear_devices_verified_bytes_used(struct btrfs_fs_info *fs_info)
+{
+	struct btrfs_fs_devices *seed_devs;
+	struct btrfs_device *dev;
+
+	mutex_lock(&uuid_mutex);
+	list_for_each_entry(dev, &fs_info->fs_devices->devices, dev_list)
+		dev->verified_bytes_used = 0;
+	list_for_each_entry(seed_devs, &fs_info->fs_devices->seed_list, seed_list) {
+		list_for_each_entry(dev, &seed_devs->devices, dev_list)
+			dev->verified_bytes_used = 0;
+	}
+	mutex_unlock(&uuid_mutex);
+}
+
 static int verify_one_dev_extent(struct btrfs_fs_info *fs_info,
 				 u64 chunk_offset, u64 devid,
 				 u64 physical_offset, u64 physical_len)
@@ -8677,6 +8693,7 @@ static int verify_one_dev_extent(struct btrfs_fs_info *fs_info,
 	struct btrfs_dev_lookup_args args = { .devid = devid };
 	struct btrfs_chunk_map *map;
 	struct btrfs_device *dev;
+	u64 physical_end;
 	u64 stripe_len;
 	bool found = false;
 	int ret = 0;
@@ -8731,6 +8748,7 @@ static int verify_one_dev_extent(struct btrfs_fs_info *fs_info,
 	"dev extent physical offset %llu devid %llu has no corresponding chunk",
 			physical_offset, devid);
 		ret = -EUCLEAN;
+		goto out;
 	}
 
 	/* Make sure no dev extent is beyond device boundary */
@@ -8741,7 +8759,8 @@ static int verify_one_dev_extent(struct btrfs_fs_info *fs_info,
 		goto out;
 	}
 
-	if (unlikely(physical_offset + physical_len > dev->disk_total_bytes)) {
+	if (unlikely(check_add_overflow(physical_offset, physical_len, &physical_end) ||
+		     physical_end > dev->disk_total_bytes)) {
 		btrfs_err(fs_info,
 "dev extent devid %llu physical offset %llu len %llu is beyond device boundary %llu",
 			  devid, physical_offset, physical_len,
@@ -8763,6 +8782,8 @@ static int verify_one_dev_extent(struct btrfs_fs_info *fs_info,
 		}
 	}
 
+	dev->verified_bytes_used += physical_len;
+
 out:
 	btrfs_free_chunk_map(map);
 	return ret;
@@ -8791,6 +8812,42 @@ static int verify_chunk_dev_extent_mapping(struct btrfs_fs_info *fs_info)
 	return ret;
 }
 
+static int verify_devices_bytes_used(const struct btrfs_fs_info *fs_info)
+{
+	struct btrfs_fs_devices *seed_devs;
+	struct btrfs_device *dev;
+	int ret = 0;
+
+	mutex_lock(&uuid_mutex);
+	list_for_each_entry(dev, &fs_info->fs_devices->devices, dev_list) {
+		if (dev->devid == BTRFS_DEV_REPLACE_DEVID)
+			continue;
+		if (unlikely(dev->bytes_used != dev->verified_bytes_used)) {
+			btrfs_err(fs_info,
+			"devid %llu bytes used mismatch, have %llu expect %llu",
+				  dev->devid, dev->bytes_used,
+				  dev->verified_bytes_used);
+			ret = -EUCLEAN;
+			goto out;
+		}
+	}
+	list_for_each_entry(seed_devs, &fs_info->fs_devices->seed_list, seed_list) {
+		list_for_each_entry(dev, &seed_devs->devices, dev_list) {
+			if (unlikely(dev->bytes_used != dev->verified_bytes_used)) {
+				btrfs_err(fs_info,
+			"devid %llu bytes used mismatch, have %llu expect %llu",
+					  dev->devid, dev->bytes_used,
+					  dev->verified_bytes_used);
+				ret = -EUCLEAN;
+				goto out;
+			}
+		}
+	}
+out:
+	mutex_unlock(&uuid_mutex);
+	return ret;
+}
+
 /*
  * Ensure that all dev extents are mapped to correct chunk, otherwise
  * later chunk allocation/free would cause unexpected behavior.
@@ -8820,6 +8877,8 @@ int btrfs_verify_dev_extents(struct btrfs_fs_info *fs_info)
 	if (btrfs_test_opt(fs_info, IGNOREBADROOTS))
 		return 0;
 
+	clear_devices_verified_bytes_used(fs_info);
+
 	key.objectid = 1;
 	key.type = BTRFS_DEV_EXTENT_KEY;
 	key.offset = 0;
@@ -8852,7 +8911,7 @@ int btrfs_verify_dev_extents(struct btrfs_fs_info *fs_info)
 
 		btrfs_item_key_to_cpu(leaf, &key, slot);
 		if (key.type != BTRFS_DEV_EXTENT_KEY)
-			break;
+			goto next;
 		devid = key.objectid;
 		physical_offset = key.offset;
 
@@ -8875,6 +8934,7 @@ int btrfs_verify_dev_extents(struct btrfs_fs_info *fs_info)
 		prev_devid = devid;
 		prev_dev_ext_end = physical_offset + physical_len;
 
+next:
 		ret = btrfs_next_item(root, path);
 		if (ret < 0)
 			return ret;
@@ -8883,12 +8943,17 @@ int btrfs_verify_dev_extents(struct btrfs_fs_info *fs_info)
 			break;
 		}
 	}
+	btrfs_release_path(path);
 
 	/* Ensure all chunks have corresponding dev extents */
 	ret = verify_chunk_dev_extent_mapping(fs_info);
 	if (ret < 0)
 		return ret;
 
+	ret = verify_devices_bytes_used(fs_info);
+	if (ret < 0)
+		return ret;
+
 	mutex_lock(&fs_info->chunk_mutex);
 	btrfs_update_per_profile_avail(fs_info);
 	mutex_unlock(&fs_info->chunk_mutex);
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 1c4cfb21a..49368b0f2 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -217,6 +217,9 @@ struct btrfs_device {
 	 * available space calculation.
 	 */
 	u64 per_profile_allocated;
+
+	/* For mount time dev extent verification. */
+	u64 verified_bytes_used;
 };
 
 /*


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
