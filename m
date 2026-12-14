Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239699;
	b=vJTSPVA4EVqa0zqPpMo2qox+XOUkQvBixzdySvftl75XupzxEsrcixyW1aPTGM6pupHG
	 tZX2m37t812AmGqaTd+mX4fEviHKlDnv7/uKZGmgNEdZerjV2ttKyRigcP6fD8kfKy1iO
	 Okw9BiLfAWqrRKwaGqfGer79jK1cFZV1Womw9GsCprIM0c9E8Ej4m90tDeEBvI6M6FDq/
	 tU7x6j4zxvdb1zK4+0tFjSvOMaaUvujAvF3Jz0fCmgUpt4mRN1crCPM3nuPhZ8Ozng7YV
	 2s3jHS+43slylX0TxbcWWs+Rp0RFPdd7XYAOvld4MkDEob/vmaqXBB/9sQDXG/rDiDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239699;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zxzrdjjXj4q+slE15yAnKNKA+0kkg4OVYICQ1nKaZSo=;
	b=Q2eS5lvsqKl2AsIxIuaK0rcSZWxllk3xgiT1Fzxo61Eja2Qtpe0AGGtxkuHLaiohU2fU
	 wMs/GDvay9qBA8isjoBic8zDla2/tGgAVavMDgEOElEFWDZTAG06vQX6VcCFUxJ1Nj9s7
	 HGFO/A/rqi9mbGtGv/GcgiQnNFDSqAC8jAFAiBNyLaWChZqJNizpGT8m3g4/LpeL9Vnx0
	 R4dgVXW5LOXMmwzVXY9TcsbB/ikEGmSBWl9FYoPbtbCo5YtfczyIdoXn3ZhKWzaSJI+ZV
	 sMKxpAwswctpXc+arYZYDbyKmtVuZ2UOvsiA/hvhiF59O9K9riE6NE+sZC0cva63+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC211606A698
	for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 09:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC211606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ad76c01c1so3669030eaf.3
        for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 01:14:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239698; x=1797844498;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxzrdjjXj4q+slE15yAnKNKA+0kkg4OVYICQ1nKaZSo=;
        b=twM9+A7cjHswE12t7N5Cyjdm28cr67f/TmSyDK7W9FIxUn76yfILvnwUErf3h0XXwr
         SODEbhFaZisiav5Q2YJ1iWXvDrElQBPOXkDShxWMGNBzKcqwZlTRPskynt0f/xa/y48C
         g44OR9bixN5+qm0vC4Td1WIIioi163j4SAsz//k9UFLRC+nCTNm5ZKYqzznD7QFEgNNl
         cu2j0fVVvuqmX6Os+E0Jfx1TrNESWBQm6Y5YNmCsspYf4cc24wU+vorMMJ5jSMIltPJ1
         4CKZ4Gc6jZKKGhCGF0gkMo3LmtCoMbdEm5MMu0CoX8VDmY9ERzxUbS9QNwh13PTpiF6s
         VfKQ==
X-Gm-Message-State: APuU4Z9N/o//ZjQ1i93jr87lXqjiSFhiCIiEDf7ZP5B2OBRJrcwHCI8B
	HipcuhJI0TiZl2YOqJfb0/Xcq+lB6VI2KGHJ8NNGS+hb3RqYB9TZhFrqq8iq8uEpFFjOts8hAUb
	Gt6KZGcIU1IJ9o0i2/wloNDPRqT8xmvL+nmu1Wl8XuTw9FefESR12neTmJPQ=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:60f:b0:71a:e02c:7049 with SMTP id
 006d021491bc7-71c623b5f0amr5934515eaf.33.1797239697899; Mon, 14 Dec 2026
 01:14:57 -0800 (PST)
Date: Mon, 14 Dec 2026 01:14:57 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1fb391.52e61036.2cb50a.0021.GAE@google.com>
Subject: [moderation/CI] Re: wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
From: syzbot ci <syzbot+ci56ae3385d92658d7@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
https://lore.kernel.org/all/20261207085338.217146-1-dmantipov@yandex.ru
* [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again

and found the following issue:
KASAN: slab-use-after-free Write in sk_skb_reason_drop

Full report is available here:
https://ci.syzbot.org/series/151b89cd-5d61-46cf-a43f-dfc8d381cc30

***

KASAN: slab-use-after-free Write in sk_skb_reason_drop

tree:      wireless-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/wireless/wireless-next.git
base:      9bdf19a2c2479b79c9d11a5390d793f57287cd12
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/b818fce5-f66a-410b-bb6d-210bce28344d/config
syz repro: https://ci.syzbot.org/findings/193e88c3-0a71-46be-ab01-f5aa6eabb51f/syz_repro

==================================================================
BUG: KASAN: slab-use-after-free in instrument_atomic_read_write include/linux/instrumented.h:112 [inline]
BUG: KASAN: slab-use-after-free in atomic_fetch_sub_release include/linux/atomic/atomic-instrumented.h:400 [inline]
BUG: KASAN: slab-use-after-free in __refcount_sub_and_test include/linux/refcount.h:389 [inline]
BUG: KASAN: slab-use-after-free in __refcount_dec_and_test include/linux/refcount.h:432 [inline]
BUG: KASAN: slab-use-after-free in refcount_dec_and_test include/linux/refcount.h:450 [inline]
BUG: KASAN: slab-use-after-free in skb_unref include/linux/skbuff.h:1306 [inline]
BUG: KASAN: slab-use-after-free in __sk_skb_reason_drop net/core/skbuff.c:1233 [inline]
BUG: KASAN: slab-use-after-free in sk_skb_reason_drop+0x37/0x110 net/core/skbuff.c:1262
Write of size 4 at addr ffff88817b069a64 by task kworker/1:0/25

CPU: 1 UID: 0 PID: 25 Comm: kworker/1:0 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events request_firmware_work_func
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 check_region_inline mm/kasan/generic.c:-1 [inline]
 kasan_check_range+0x264/0x2c0 mm/kasan/generic.c:200
 instrument_atomic_read_write include/linux/instrumented.h:112 [inline]
 atomic_fetch_sub_release include/linux/atomic/atomic-instrumented.h:400 [inline]
 __refcount_sub_and_test include/linux/refcount.h:389 [inline]
 __refcount_dec_and_test include/linux/refcount.h:432 [inline]
 refcount_dec_and_test include/linux/refcount.h:450 [inline]
 skb_unref include/linux/skbuff.h:1306 [inline]
 __sk_skb_reason_drop net/core/skbuff.c:1233 [inline]
 sk_skb_reason_drop+0x37/0x110 net/core/skbuff.c:1262
 kfree_skb_reason include/linux/skbuff.h:1337 [inline]
 kfree_skb include/linux/skbuff.h:1346 [inline]
 ath9k_wmi_cmd+0x34b/0x590 drivers/net/wireless/ath/ath9k/wmi.c:366
 ath9k_regread+0xe7/0x160 drivers/net/wireless/ath/ath9k/htc_drv_init.c:242
 ath9k_hw_read_revisions drivers/net/wireless/ath/ath9k/hw.c:288 [inline]
 __ath9k_hw_init drivers/net/wireless/ath/ath9k/hw.c:573 [inline]
 ath9k_hw_init+0x4c4/0x2210 drivers/net/wireless/ath/ath9k/hw.c:701
 ath9k_init_priv drivers/net/wireless/ath/ath9k/htc_drv_init.c:662 [inline]
 ath9k_init_device drivers/net/wireless/ath/ath9k/htc_drv_init.c:839 [inline]
 ath9k_htc_probe_device+0xb66/0x2370 drivers/net/wireless/ath/ath9k/htc_drv_init.c:966
 ath9k_htc_hw_init+0x32/0x70 drivers/net/wireless/ath/ath9k/htc_hst.c:532
 ath9k_hif_usb_firmware_cb+0x214/0x4b0 drivers/net/wireless/ath/ath9k/hif_usb.c:1255
 request_firmware_work_func+0xf7/0x2d0 drivers/base/firmware_loader/main.c:1164
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3580
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3661
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Allocated by task 25:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 unpoison_slab_object mm/kasan/common.c:354 [inline]
 __kasan_slab_alloc+0x6c/0x80 mm/kasan/common.c:380
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_node_noprof+0x34f/0x600 mm/slub.c:5105
 __alloc_skb+0x1d4/0x680 net/core/skbuff.c:726
 alloc_skb include/linux/skbuff.h:1398 [inline]
 ath9k_wmi_cmd+0xb8/0x590 drivers/net/wireless/ath/ath9k/wmi.c:329
 ath9k_regread+0xe7/0x160 drivers/net/wireless/ath/ath9k/htc_drv_init.c:242
 ath9k_hw_read_revisions drivers/net/wireless/ath/ath9k/hw.c:288 [inline]
 __ath9k_hw_init drivers/net/wireless/ath/ath9k/hw.c:573 [inline]
 ath9k_hw_init+0x4c4/0x2210 drivers/net/wireless/ath/ath9k/hw.c:701
 ath9k_init_priv drivers/net/wireless/ath/ath9k/htc_drv_init.c:662 [inline]
 ath9k_init_device drivers/net/wireless/ath/ath9k/htc_drv_init.c:839 [inline]
 ath9k_htc_probe_device+0xb66/0x2370 drivers/net/wireless/ath/ath9k/htc_drv_init.c:966
 ath9k_htc_hw_init+0x32/0x70 drivers/net/wireless/ath/ath9k/htc_hst.c:532
 ath9k_hif_usb_firmware_cb+0x214/0x4b0 drivers/net/wireless/ath/ath9k/hif_usb.c:1255
 request_firmware_work_func+0xf7/0x2d0 drivers/base/firmware_loader/main.c:1164
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3580
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3661
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Freed by task 0:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kmem_cache_free+0x184/0x660 mm/slub.c:6764
 hif_usb_regout_cb+0x10b/0x180 drivers/net/wireless/ath/ath9k/hif_usb.c:89
 __usb_hcd_giveback_urb+0x378/0x540 drivers/usb/core/hcd.c:1657
 dummy_timer+0xa9a/0x4ce0 drivers/usb/gadget/udc/dummy_hcd.c:2051
 __run_hrtimer kernel/time/hrtimer.c:2079 [inline]
 __hrtimer_run_queues+0x3bc/0xa10 kernel/time/hrtimer.c:2136
 hrtimer_run_softirq+0x1e3/0x2e0 kernel/time/hrtimer.c:2153
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 invoke_softirq kernel/softirq.c:542 [inline]
 __irq_exit_rcu+0xc6/0x220 kernel/softirq.c:786
 irq_exit_rcu+0x9/0x30 kernel/softirq.c:809
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0xa6/0xc0 arch/x86/kernel/apic/apic.c:1062
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674

The buggy address belongs to the object at ffff88817b069980
 which belongs to the cache skbuff_head_cache of size 240
The buggy address is located 228 bytes inside of
 freed 240-byte region [ffff88817b069980, ffff88817b069a70)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x17b068
head: order:1 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x57ff00000000040(head|node=1|zone=2|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 057ff00000000040 ffff888160418c80 dead000000000122 0000000000000000
raw: 0000000000000000 0000000200150015 00000000f5000000 0000000000000000
head: 057ff00000000040 ffff888160418c80 dead000000000122 0000000000000000
head: 0000000000000000 0000000200150015 00000000f5000000 0000000000000000
head: 057ff00000000001 ffffffffffffff81 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000002
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 1, migratetype Unmovable, gfp_mask 0xf2820(GFP_ATOMIC|__GFP_NOWARN|__GFP_NORETRY|__GFP_MEMALLOC|__GFP_COMP|__GFP_NOMEMALLOC), pid 0, tgid 0 (swapper/1), ts 72210773712
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1873
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1881
 get_page_from_freelist+0x22a1/0x22e0 mm/page_alloc.c:3963
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5505
 alloc_slab_page mm/slub.c:3384 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3499
 new_slab mm/slub.c:3550 [inline]
 refill_objects+0x2d5/0x350 mm/slub.c:7554
 refill_sheaf mm/slub.c:2917 [inline]
 __pcs_replace_empty_main+0x2c8/0x6c0 mm/slub.c:4811
 alloc_from_pcs mm/slub.c:4887 [inline]
 slab_alloc_node mm/slub.c:5021 [inline]
 kmem_cache_alloc_node_noprof+0x432/0x600 mm/slub.c:5105
 __alloc_skb+0x1d4/0x680 net/core/skbuff.c:726
 __netdev_alloc_skb+0xc2/0x820 net/core/skbuff.c:799
 netdev_alloc_skb include/linux/skbuff.h:3532 [inline]
 dev_alloc_skb include/linux/skbuff.h:3545 [inline]
 __ieee80211_beacon_get+0xcfd/0x1920 net/mac80211/tx.c:5955
 ieee80211_beacon_get_tim+0xbd/0x2c0 net/mac80211/tx.c:6077
 ieee80211_beacon_get include/net/mac80211.h:5954 [inline]
 mac80211_hwsim_beacon_tx+0x378/0x820 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2512
 __iterate_interfaces+0x2af/0x5a0 net/mac80211/util.c:774
 ieee80211_iterate_active_interfaces_atomic+0xdb/0x180 net/mac80211/util.c:810
 mac80211_hwsim_beacon+0xaf/0x240 drivers/net/wireless/virtual/mac80211_hwsim_main.c:2548
page last free pid 1311 tgid 1311 ts 71923319346 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1415 [inline]
 __free_frozen_pages+0xd1a/0xe10 mm/page_alloc.c:2971
 __slab_free+0x269/0x2c0 mm/slub.c:5926
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0x99/0x100 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x148/0x160 mm/kasan/quarantine.c:286
 __kasan_slab_alloc+0x22/0x80 mm/kasan/common.c:364
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 __do_kmalloc_node mm/slub.c:5530 [inline]
 __kmalloc_noprof+0x302/0x710 mm/slub.c:5556
 _kmalloc_noprof include/linux/slab.h:995 [inline]
 usb_alloc_urb+0x46/0x150 drivers/usb/core/urb.c:75
 hif_usb_send_regout drivers/net/wireless/ath/ath9k/hif_usb.c:107 [inline]
 hif_usb_send+0x104/0xb70 drivers/net/wireless/ath/ath9k/hif_usb.c:474
 htc_issue_send drivers/net/wireless/ath/ath9k/htc_hst.c:35 [inline]
 htc_connect_service+0xab4/0x1280 drivers/net/wireless/ath/ath9k/htc_hst.c:286
 ath9k_wmi_connect+0xf8/0x1d0 drivers/net/wireless/ath/ath9k/wmi.c:280
 ath9k_init_htc_services+0xe3/0x680 drivers/net/wireless/ath/ath9k/htc_drv_init.c:146
 ath9k_htc_probe_device+0x298/0x2370 drivers/net/wireless/ath/ath9k/htc_drv_init.c:962
 ath9k_htc_hw_init+0x32/0x70 drivers/net/wireless/ath/ath9k/htc_hst.c:532
 ath9k_hif_usb_firmware_cb+0x214/0x4b0 drivers/net/wireless/ath/ath9k/hif_usb.c:1255
 request_firmware_work_func+0xf7/0x2d0 drivers/base/firmware_loader/main.c:1164
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3580

Memory state around the buggy address:
 ffff88817b069900: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff88817b069980: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff88817b069a00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fc fc
                                                       ^
 ffff88817b069a80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff88817b069b00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[dmantipov@yandex.ru hqjagain@gmail.com kvalo@kernel.org linux-wireless@vger.kernel.org lvc-project@linuxtesting.org navid.emamdoost@gmail.com stable@vger.kernel.org toke@toke.dk]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

