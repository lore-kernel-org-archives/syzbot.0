Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499670;
	b=IZ8duLH9Fzjg6WiiLvtGbPcyP3HArgVqh7Gu/BPIgo6e7iLh/gN9w4+BYYLfNFywTOTv
	 pKRXrkehCWRNK3VhfjsJJ0NaIjcKaoFXjGk8mjXEA2Vb7a3/WDmKXSEScu8+VH3pegT7E
	 7oMUai4MgtcFfsF9rb4/UETkTd+AKifLeRTCLWRHqKLO6P5E3pHqy/pUDN6mDcv0n8RVd
	 hykhzKfjPWB6kKl2cGfezsRGF9WvTr9Su9q08d31iLh8GZvyGcZClffpzP8z7DnmS1i4y
	 l6Wc09BJ7qfkq6UFZssLO3+tAnuudSt6KYFzFjQFBBoztTYOeh2PBjF6HZxtIAiwNjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499670;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NIwh8CVCgLYrCr+NOHQusD2/tJUx+FR1zg76a9vEFzI=;
	b=akl08NbUByPpYOJInD52DMttmn5dh62EkDtHnhB3za6fqUVFYGmkCdK/OxquQgnnNimp
	 kF5qBpxa4LRWYQ77IfOPJ8M0ZTHV+KmtJuCaFQy9qcZLWeHKVjF2N2urSlEWOhhZ0BSYE
	 v2SgMWXTXNQI6hYSfNtrOdtQArZBYnqHkCR/dA1zEUodHnIlrKQ2OGbZXPPszFoUk5Anb
	 1t8OA4ZzkJKUcB6SUs74Z4y04W2wzBANDyCdfmIXIxwVkCRHgCAMBqCeoeSmBvzRvzbXP
	 i7AZCnjEKgFp43MZMaLZFZTCDxtUHxt++xUZtOMnnLxqNDS3fwplmKZmJO5QpHovfGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA26606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 23:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-866668c388eso6367875a34.2
        for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 15:14:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499669; x=1799104469;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NIwh8CVCgLYrCr+NOHQusD2/tJUx+FR1zg76a9vEFzI=;
        b=vZkXRKkhBX8NCVF7wHQdC0DT+ipm9r++MZG4Dia0m41nhhj0JRkv1TWXkDS523Lliv
         ljQCg4p6Opwz4PGgYvwEIijHiRKyJl+aP83Wz0XnTG79saHsbxjs3fliq6JlcjtYZosp
         fGuPkGf0T6dzJOvIBAWFsBJ36DMUxkH9KbZ0gRh5VViyWqwKGJ8qc43XodG0rYCf4eJV
         nskHqr6lsqfxbMGRaKl5MMYciYlRd4BZ0DHanLVCaxLNFH/UPOZzvzdK8rMHZCrQU0pb
         vihWTZUwa1CDYYI1e86VCuuAek8i/Dv+N3xS2YnjWhfKuoUl01mhVh8S9jC8DOsKU7C6
         lgPQ==
X-Gm-Message-State: AB4q+uH2lRZ+NC2PcqVB530Qt7dg/VFMFl1hg2esWVacF4xHbAL33FFt
	i4zNeYpGD3U0kJw8VHyKSonKYJV+iMlj9ZhEG/5hWKsgUw32buSFE05F55ZLY+3GpJx7d1QOSlE
	+520lAYB7AjB4Mk1g3m2LWRTbAC+4IaU1aNwFdo3jA6jbO9kHWGkW9IVNLP4=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b25:b0:56a:dc07:f216 with SMTP id
 5614622812f47-5899a497aa1mr21366450b6e.5.1798499669204; Mon, 28 Dec 2026
 15:14:29 -0800 (PST)
Date: Mon, 28 Dec 2026 15:14:29 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b32ed55.c835f8c0.2fdb71.0031.GAE@google.com>
Subject: [moderation/CI] Re: PCI/P2PDMA: Add interface for GPU DIO of sparse file
From: syzbot ci <syzbot+ci517ff03641c89e03@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] PCI/P2PDMA: Add interface for GPU DIO of sparse file
https://lore.kernel.org/all/20261221112449.1079529-1-xue01.he@samsung.com
* [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file

and found the following issue:
BUG: Bad page state in refill_objects

Full report is available here:
https://ci.syzbot.org/series/9c2bb8e4-50e7-4f31-b60d-758880e2b801

***

BUG: Bad page state in refill_objects

tree:      vfs
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/vfs/vfs.git
base:      b309d33ec57dd598b952e8a80e55d0e1b279b856
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/a875fa7f-fc10-4109-b1d6-3a93d0f0f26e/config
AI triage: https://ci.syzbot.org/findings/523d6d81-c02c-4c9f-8e1d-4920b2aaa5fa/triage_trajectory

BUG: Bad page state in process syz.2.55  pfn:1be661
page does not match folio
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffffffffffffffff pfn:0x1be661
ksm flags: 0x57ff00000000000(node=1|zone=2|lastcpupid=0x7ff)
raw: 057ff00000000000 0000000000000000 00000000ffffffff ffffffffffffffff
raw: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000000
page dumped because: nonzero pincount
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd2820(GFP_ATOMIC|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 23, tgid 23 (ksoftirqd/1), ts 52449282230
 post_alloc_hook+0x1f9/0x250
 get_page_from_freelist+0x220f/0x2280
 __alloc_frozen_pages_noprof+0x1fe/0x410
 allocate_slab+0x7d/0x5e0
 refill_objects+0x2d5/0x350
 __pcs_replace_empty_main+0x2c8/0x6c0
 __kmalloc_noprof+0x476/0x710
 ieee802_11_parse_elems_full+0x14b/0x2a10
 ieee80211_inform_bss+0x1b3/0x1150
 cfg80211_inform_single_bss_data+0xd9c/0x1be0
 cfg80211_inform_bss_data+0x25b/0x3be0
 cfg80211_inform_bss_frame_data+0x51a/0xae0
 ieee80211_bss_info_update+0x772/0xa30
 ieee80211_scan_rx+0x552/0xa40
 ieee80211_rx_list+0x407b/0x4c10
 ieee80211_rx_napi+0x1ad/0x3d0
page last free pid 5682 tgid 5682 ts 52334786105 stack trace:
 __free_frozen_pages+0xc97/0xd90
 __slab_free+0x269/0x2c0
 qlist_free_all+0x99/0x100
 kasan_quarantine_reduce+0x148/0x160
 __kasan_slab_alloc+0x22/0x80
 kmem_cache_alloc_node_noprof+0x34f/0x600
 __alloc_skb+0x1db/0x7a0
 mld_newpack+0x165/0xcb0
 add_grec+0x119f/0x19d0
 mld_send_initial_cr+0x288/0x550
 ipv6_mc_dad_complete+0x87/0x410
 addrconf_dad_completed+0x8af/0xe60
 addrconf_dad_work+0xcf8/0x15c0
 process_scheduled_works+0xc3d/0x1630
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
Modules linked in:
CPU: 1 UID: 0 PID: 6163 Comm: syz.2.55 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 bad_page+0xdc/0x120
 free_tail_page_prepare+0x25b/0x3e0
 __free_frozen_pages+0x930/0xd90
 __slab_free+0x269/0x2c0
 qlist_free_all+0x99/0x100
 kasan_quarantine_reduce+0x148/0x160
 __kasan_slab_alloc+0x22/0x80
 __kmalloc_noprof+0x302/0x710
 copy_splice_read+0x16f/0xaa0
 splice_direct_to_actor+0x4b6/0xcb0
 do_splice_direct+0x195/0x290
 do_sendfile+0x52e/0x7c0
 __se_sys_sendfile64+0x144/0x1a0
 do_syscall_64+0x166/0x520
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fa2b4fa9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fa2b5e74028 EFLAGS: 00000246 ORIG_RAX: 0000000000000028
RAX: ffffffffffffffda RBX: 00007fa2b5235fa0 RCX: 00007fa2b4fa9c99
RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
RBP: 00007fa2b503b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000080000001 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fa2b5236038 R14: 00007fa2b5235fa0 R15: 00007fff4998fbe8
 </TASK>
BUG: Bad page state in process syz.2.55  pfn:1be660
page: refcount:-1 mapcount:0 mapping:0000000000000000 index:0xffff8881be665000 pfn:0x1be660
head: order:0 mapcount:0 entire_mapcount:1 nr_pages_mapped:0 pincount:0
flags: 0x57ff00000000040(head|node=1|zone=2|lastcpupid=0x7ff)
raw: 057ff00000000040 ffff888100041dc0 dead000000000100 0000000000000000
raw: ffff8881be665000 0000000000100000 ffffffffffffffff 0000000000000000
head: 057ff00000000040 ffff888100041dc0 dead000000000100 0000000000000000
head: ffff8881be665000 0000000000100000 ffffffffffffffff 0000000000000000
head: 057ff00000000000 0000000000000000 00000000ffffffff 0000000000000000
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000000
page dumped because: nonzero _refcount
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd2820(GFP_ATOMIC|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 23, tgid 23 (ksoftirqd/1), ts 52449282230
 post_alloc_hook+0x1f9/0x250
 get_page_from_freelist+0x220f/0x2280
 __alloc_frozen_pages_noprof+0x1fe/0x410
 allocate_slab+0x7d/0x5e0
 refill_objects+0x2d5/0x350
 __pcs_replace_empty_main+0x2c8/0x6c0
 __kmalloc_noprof+0x476/0x710
 ieee802_11_parse_elems_full+0x14b/0x2a10
 ieee80211_inform_bss+0x1b3/0x1150
 cfg80211_inform_single_bss_data+0xd9c/0x1be0
 cfg80211_inform_bss_data+0x25b/0x3be0
 cfg80211_inform_bss_frame_data+0x51a/0xae0
 ieee80211_bss_info_update+0x772/0xa30
 ieee80211_scan_rx+0x552/0xa40
 ieee80211_rx_list+0x407b/0x4c10
 ieee80211_rx_napi+0x1ad/0x3d0
page last free pid 5682 tgid 5682 ts 52334786105 stack trace:
 __free_frozen_pages+0xc97/0xd90
 __slab_free+0x269/0x2c0
 qlist_free_all+0x99/0x100
 kasan_quarantine_reduce+0x148/0x160
 __kasan_slab_alloc+0x22/0x80
 kmem_cache_alloc_node_noprof+0x34f/0x600
 __alloc_skb+0x1db/0x7a0
 mld_newpack+0x165/0xcb0
 add_grec+0x119f/0x19d0
 mld_send_initial_cr+0x288/0x550
 ipv6_mc_dad_complete+0x87/0x410
 addrconf_dad_completed+0x8af/0xe60
 addrconf_dad_work+0xcf8/0x15c0
 process_scheduled_works+0xc3d/0x1630
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
Modules linked in:
CPU: 1 UID: 0 PID: 6163 Comm: syz.2.55 Tainted: G    B               syzkaller #0 PREEMPT(full) 
Tainted: [B]=BAD_PAGE
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 bad_page+0xdc/0x120
 __free_frozen_pages+0xd3b/0xd90
 __slab_free+0x269/0x2c0
 qlist_free_all+0x99/0x100
 kasan_quarantine_reduce+0x148/0x160
 __kasan_slab_alloc+0x22/0x80
 __kmalloc_noprof+0x302/0x710
 copy_splice_read+0x16f/0xaa0
 splice_direct_to_actor+0x4b6/0xcb0
 do_splice_direct+0x195/0x290
 do_sendfile+0x52e/0x7c0
 __se_sys_sendfile64+0x144/0x1a0
 do_syscall_64+0x166/0x520
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fa2b4fa9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fa2b5e74028 EFLAGS: 00000246 ORIG_RAX: 0000000000000028
RAX: ffffffffffffffda RBX: 00007fa2b5235fa0 RCX: 00007fa2b4fa9c99
RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
RBP: 00007fa2b503b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000080000001 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fa2b5236038 R14: 00007fa2b5235fa0 R15: 00007fff4998fbe8
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[bhelgaas@google.com brauner@kernel.org linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org linux-pci@vger.kernel.org linux-xfs@vger.kernel.org logang@deltatee.com xue01.he@samsung.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

