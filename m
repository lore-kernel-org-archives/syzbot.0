Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698464;
	b=Vcn52axr13jI/0yXPsX3Bw5823I7rRm4RXVK0tYqOma9ETXUe3GX3OgAlVtNOK6+YAxa
	 pEWUVah29mhOrS4zeE1lq5VmBDI+UBkMi8VVp0ZaLQQVL8p2joHJeSx0AZPrfnZSvm/jd
	 Fai+ERLDhCFzXwKEaOdLFPPVE+5u32xGOiDEXR3KDLfcldPPgPVHoJYyFiBZHhnVHdKzm
	 dOLU8U9gbpbLSlU4Rr/dbzbfMnVwbnrIKXm9vbKeZKD2pPZRY3UJyMN1ettydpUi/A3Xz
	 R6xfgR01pYvaxVc/2glwrmXc4nnc/JMj5NKiH+c3XbSeat9FfovoqK4dxdGZmOcTjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=41wytquHgLkkV2vgJPO374o9yvNEjNdJmM/pN5GfsVs=;
	b=vvnd15lc65p0o9jKHiLS1Xtj/9QgeOpiO8eiUvfk0rOEhifQW6MQjg/aBFo/DNpy5TT+
	 UD8BwVIuBa03pt3/1J8M3U9w6/iJnoeZuV+wThGX+MJl/Im0+9gSWsqZarg1hkGBVrpTZ
	 MuHKqomNo3xVGEdcH8+xXGwNzZy/TTR2YH4+uWWqKaNCOTbY3wTXuA2PArljfFVkRoXR0
	 cCRl5mQcPuHHO77AaDkf5fSdKpgoprfg4+zPy7NxjMDONyD61p41Qn37fcVTYYX1qeYbG
	 zblVSUUrs6z+lmKEtu+Z97Ww958EnTs449JTtNejx1FlqfG2TnczzVLSzgR56J6Dl4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVi6E2qt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1D702606A31F
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 06:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVi6E2qt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A11101F000DA;
	Thu, 31 Dec 2026 06:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798698463;
	bh=41wytquHgLkkV2vgJPO374o9yvNEjNdJmM/pN5GfsVs=;
	h=From:To:Cc:Subject:Date;
	b=fVi6E2qt8J/TU77YLoQGEcmmSOmyDaZkFQwVcliMpsIFIixEm4X00dVqI4GFQLr4/
	 PNRzxEhB6V80F4uaWzenRKNArkLtL+PLwavcYDcwBXzcKNwVzN31wYSLSJupD3swsH
	 CTA5Wwq9SSimh3M3BD+qhnxO+PUdRB5IPzN9TlApO/pIxGikZQpIk10XsXo2WctQO7
	 xi63oP4MnpUG0fnxYl4nRWDlwR6XktVTe6/qoYCBp1CZV2MiDcvL3q6CZVzUSTERKC
	 1IZ9UdCTMAuXDN+G8RO4WHPxJpkunEmTAr1qTsTHmBv3qU4oIIUycKsna75oPPERrP
	 1Z2VAFcqt6gCg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] ocfs2: prevent cluster 0 allocation and e_leaf_clusters overflow
Message-ID: <da8cdc6a-37b8-409d-959f-6b1ef98c9d76@mail.kernel.org>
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
Date: Thu, 31 Dec 2026 06:27:43 +0000 (UTC)

In OCFS2, physical cluster 0 (block 0) is never a valid allocation target,
and phys == 0 / e_blkno == 0 are reserved sentinels denoting unallocated
holes. On a corrupted image, a write can trigger kernel BUG at
fs/ocfs2/aops.c:1161 (BUG_ON(*phys == 0) in ocfs2_write_cluster()) when
ocfs2_get_clusters() returns 0 with *phys == 0. First, neither group
descriptor validation nor the cluster allocator enforces that bit 0 of
bg_bitmap is always reserved (physical cluster 0 in
first_cluster_group_blkno, and the group descriptor block/cluster itself in
all other groups). If bit 0 is clear on disk or freed by a corrupted range
starting at bit 0, __ocfs2_claim_clusters() can allocate cluster 0 via
either the main bitmap or local alloc window; inserting that extent caches
ei_phys == 0 in the in-memory extent map, bypassing the !rec->e_blkno
corruption check in ocfs2_get_clusters_nocache(). On non-sparse
filesystems, the same zero mapping can trigger BUG_ON(phys == 0) in
ocfs2_populate_write_desc().

A second path reaches the same BUG_ON(*phys == 0) during unwritten extent
conversion in ocfs2_write_cluster(): neither ocfs2_extent_rec_contig() nor
ocfs2_figure_merge_contig_type() checks whether coalescing contiguous
extent records overflows the 16-bit e_leaf_clusters field. On a corrupted
image, merging can wrap e_leaf_clusters modulo 65536 and leave the target
logical cluster uncovered on disk, causing the subsequent
ocfs2_get_clusters() lookup to treat it as a hole and return *phys == 0.

Fix both issues and harden the write path against invalid zero mappings. In
fs/ocfs2/suballoc.c, reject group descriptors in ocfs2_validate_gd_self()
if bg_bits is zero or bit 0 of bg_bitmap is clear (using the existing
do_error() helper), reject start_bit == 0 in _ocfs2_free_suballoc_bits(),
and return ocfs2_error() in __ocfs2_claim_clusters() if *cluster_start == 0
before updating ac->ac_bits_given. In fs/ocfs2/alloc.c, return CONTIG_NONE
from ocfs2_extent_rec_contig() when the combined e_leaf_clusters exceeds
U16_MAX, and track left_clusters in ocfs2_figure_merge_contig_type() so a
merge is promoted to CONTIG_LEFTRIGHT only when all three records fit
within U16_MAX (keeping CONTIG_RIGHT otherwise). In fs/ocfs2/aops.c,
replace BUG_ON(*phys == 0) in ocfs2_write_cluster() and BUG_ON(phys == 0)
in ocfs2_populate_write_desc() with ocfs2_error() and goto out to abort
cleanly.

Fixes: ccd979bdbce9 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+28cd9b044c61a64ce419@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=28cd9b044c61a64ce419
Link: https://syzkaller.appspot.com/ai_job?id=93e3cd45-814b-481f-815d-dfc23610339b
To: "Joel Becker" <jlbec@evilplan.org>
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
To: "Mark Fasheh" <mark@fasheh.com>
To: <ocfs2-devel@lists.linux.dev>
To: "Mark Fasheh" <mark.fasheh@oracle.com>
Cc: "Heming Zhao" <heming.zhao@suse.com>

---
diff --git a/fs/ocfs2/alloc.c b/fs/ocfs2/alloc.c
index fc949e594..171f40ef6 100644
--- a/fs/ocfs2/alloc.c
+++ b/fs/ocfs2/alloc.c
@@ -830,6 +830,10 @@ static enum ocfs2_contig_type
 	if (ext->e_flags != insert_rec->e_flags)
 		return CONTIG_NONE;
 
+	if ((unsigned int)le16_to_cpu(ext->e_leaf_clusters) +
+	    (unsigned int)le16_to_cpu(insert_rec->e_leaf_clusters) > U16_MAX)
+		return CONTIG_NONE;
+
 	if (ocfs2_extents_adjacent(ext, insert_rec) &&
 	    ocfs2_block_extent_contig(sb, ext, blkno))
 			return CONTIG_RIGHT;
@@ -4408,6 +4412,7 @@ static int ocfs2_figure_merge_contig_type(struct ocfs2_extent_tree *et,
 	int status = 0;
 	enum ocfs2_contig_type ret = CONTIG_NONE;
 	u32 left_cpos, right_cpos;
+	u16 left_clusters = 0;
 	struct ocfs2_extent_rec *rec = NULL;
 	struct ocfs2_extent_list *new_el;
 	struct ocfs2_path *left_path = NULL, *right_path = NULL;
@@ -4462,6 +4467,7 @@ static int ocfs2_figure_merge_contig_type(struct ocfs2_extent_tree *et,
 			if (split_rec->e_cpos == el->l_recs[index].e_cpos)
 				ret = CONTIG_RIGHT;
 		} else {
+			left_clusters = le16_to_cpu(rec->e_leaf_clusters);
 			ret = ocfs2_et_extent_contig(et, rec, split_rec);
 		}
 	}
@@ -4510,9 +4516,12 @@ static int ocfs2_figure_merge_contig_type(struct ocfs2_extent_tree *et,
 
 		contig_type = ocfs2_et_extent_contig(et, rec, split_rec);
 
-		if (contig_type == CONTIG_LEFT && ret == CONTIG_RIGHT)
-			ret = CONTIG_LEFTRIGHT;
-		else if (ret == CONTIG_NONE)
+		if (contig_type == CONTIG_LEFT && ret == CONTIG_RIGHT) {
+			if ((unsigned int)left_clusters +
+			    le16_to_cpu(split_rec->e_leaf_clusters) +
+			    le16_to_cpu(rec->e_leaf_clusters) <= U16_MAX)
+				ret = CONTIG_LEFTRIGHT;
+		} else if (ret == CONTIG_NONE)
 			ret = contig_type;
 	}
 
diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
index 4acdbb708..06e042053 100644
--- a/fs/ocfs2/aops.c
+++ b/fs/ocfs2/aops.c
@@ -1158,7 +1158,13 @@ static int ocfs2_write_cluster(struct address_space *mapping,
 		goto out;
 	}
 
-	BUG_ON(*phys == 0);
+	if (unlikely(*phys == 0)) {
+		ret = ocfs2_error(inode->i_sb,
+				  "Inode %llu has unallocated cluster at cpos %u\n",
+				  (unsigned long long)OCFS2_I(inode)->ip_blkno,
+				  cpos);
+		goto out;
+	}
 
 	p_blkno = ocfs2_clusters_to_blocks(inode->i_sb, *phys);
 	if (!should_zero)
@@ -1416,7 +1422,13 @@ static int ocfs2_populate_write_desc(struct inode *inode,
 		 * zero them.
 		 */
 		if (desc->c_cpos >= wc->w_first_new_cpos) {
-			BUG_ON(phys == 0);
+			if (unlikely(phys == 0)) {
+				ret = ocfs2_error(inode->i_sb,
+						  "Non-sparse inode %llu has unallocated cluster at cpos %u\n",
+						  (unsigned long long)OCFS2_I(inode)->ip_blkno,
+						  desc->c_cpos);
+				goto out;
+			}
 			desc->c_needs_zero = 1;
 		}
 
diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 624152e4f..8f0fe0d74 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -197,6 +197,12 @@ static int ocfs2_validate_gd_self(struct super_block *sb,
 			 8 * le16_to_cpu(gd->bg_size));
 	}
 
+	if (!le16_to_cpu(gd->bg_bits) ||
+	    !ocfs2_test_bit(0, (unsigned long *)gd->bg_bitmap)) {
+		do_error("Group descriptor #%llu has zero bits or bit 0 clear\n",
+			 (unsigned long long)bh->b_blocknr);
+	}
+
 	/*
 	 * For discontiguous block groups, validate the on-disk extent list
 	 * against the maximum number of extent records that can physically
@@ -2580,6 +2586,14 @@ int __ocfs2_claim_clusters(handle_t *handle,
 		goto bail;
 	}
 
+	if (unlikely(*cluster_start == 0)) {
+		status = ocfs2_error(osb->sb,
+				     "Claimed invalid physical cluster 0 from %s allocator\n",
+				     ac->ac_which == OCFS2_AC_USE_LOCAL ?
+				     "local" : "main");
+		goto bail;
+	}
+
 	ac->ac_bits_given += *num_clusters;
 
 bail:
@@ -3049,11 +3063,11 @@ static int _ocfs2_free_suballoc_bits(handle_t *handle,
 	 * geometry.  A corrupted image can carry a suballoc bit beyond it,
 	 * so error out instead of crashing.
 	 */
-	if ((count + start_bit) > ocfs2_bits_per_group(cl)) {
+	if (!start_bit || (count + start_bit) > ocfs2_bits_per_group(cl)) {
 		return ocfs2_error(alloc_inode->i_sb,
-				   "Allocator #%llu: freeing bits %u+%u exceeds bits per group %u\n",
+				   "Allocator #%llu: invalid freeing range start %u count %u (bits per group %u)\n",
 				   (unsigned long long)le64_to_cpu(fe->i_blkno),
-				   count, start_bit,
+				   start_bit, count,
 				   ocfs2_bits_per_group(cl));
 	}
 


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
