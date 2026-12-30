Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673114;
	b=ilyKP7FDKMcbHQJ4ZP6N8K94T+sIHqQ4IwMXYAE4U7CW/AMrtVb6IzrJgTXwTf0bF0nK
	 C5rCuRefLziF04sWJPV4s1O/iguTSYUyc/mmN/aBqkwqMOSJMyo+5u/X4zO0xz5Sk+tt4
	 ilSBLJCjbmN664Gqh91AInc/W6W6qphSd+GBkmCD3Si3G23YHkIY1LZNM03WHNmzvrVhf
	 h2Vljw47JAom9gaaBeutt2x8VYyIEQXOprBaeLXjaOW/Y4LjiP1rR4D5w9SAztG0LNb/k
	 oi5OxI/PaPjS50zcfpTPEorVOB7VLbc5dLduteoDoW6PWMzQYjUQ3GkmQ53P+SDM04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=SHF17vLqcMOpFa1IU4xpPjoXeyaEEHEFM30/egXPxv0=;
	b=QX54COEdMSujs3yR3Qm6yWOs76Bk6sPRPB/fInx9oCmSat0plNRk0VWw+E5+7ZTouciB
	 bGK6ur+hG9rsW8SdDaEj1VjjuMBvj7IWZTIMm/tbIlK8Yd/shobQOXrf4+V3DKILMhDos
	 B0HjWyoC46fcO509N7Zs6RnOSJBD+WVpOxWBK3TyueApNDfMkbSTUZ3tHEZU2Ttg+phGr
	 r6QiaWsPBO7cmYvXZDr8B+jZAMB2XbWV81JzhYYFnzBJqWyWNuPATbvoHvSBdiORfeUZd
	 wR91X1alcMIeblqGhdMqphc1goWWhWHeklg+XZuLXhgRi1tA8yIF6grivBvHyMmEC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exlCcCG3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4B117606A31F
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 23:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exlCcCG3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B9E561F000DA;
	Wed, 30 Dec 2026 23:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673113;
	bh=SHF17vLqcMOpFa1IU4xpPjoXeyaEEHEFM30/egXPxv0=;
	h=From:To:Cc:Subject:Date;
	b=exlCcCG3lHbVgsQKZ7obWwLrC9DTog7i6gWCgdORLIRteTSnJ/qS8cAI8eh0uS39j
	 3k0eUL/Fs07DUq/aqHRsYNXla6Y+cnP7MnzcoMzDftbPrzk+m72KxqYBIKAT9hHS0Z
	 0nPCKcw+JhtjGe5PjNEAhvw1PitYxu5fPP9Ctxx/rPcRPvyPGS+Z8d/UofzDHVVKHO
	 P8U1s8fD+90bsUH0x+ndJ8QksBZ7cWCeufAGDMSMzoxZfyEPEH3A6X0pqQ+yutP8z7
	 dSmcMUr4sPBYP+FA0XRM28Vcwl4mhJcWoTb1tCA+bI1cjVVJJg9YCbaGS6gT9NZBkD
	 ekw9+bjSEvWZg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] ALSA: pcm: Fix race between non-atomic ops and drain
Message-ID: <ae3276cb-b46a-4127-8736-3397a36a55aa@mail.kernel.org>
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
Date: Wed, 30 Dec 2026 23:25:13 +0000 (UTC)

Commit acac7b5e07349 ("ALSA: pcm: Fix race between non-atomic ops and
trigger-start") prevented SNDRV_PCM_IOCTL_START from starting a stream
during concurrent non-atomic operations (hw_params, hw_free, and prepare)
by checking atomic_read(&runtime->buffer_accessing) < 0 in
snd_pcm_pre_start(). However, SNDRV_PCM_IOCTL_DRAIN was overlooked: for a
playback stream in SNDRV_PCM_STATE_PREPARED with queued data,
snd_pcm_do_drain_init() calls snd_pcm_do_start() and snd_pcm_post_start()
directly, bypassing snd_pcm_pre_start().

When snd_pcm_drain() races with a concurrent snd_pcm_prepare(),
snd_pcm_hw_params(), or snd_pcm_hw_free(), the drain path starts the stream
and sets runtime->state to SNDRV_PCM_STATE_DRAINING while the non-atomic
operation holds runtime->buffer_accessing < 0. Once the non-atomic
operation completes, it overwrites runtime->state back to PREPARED, SETUP,
or OPEN while the hardware timer remains active and runtime->stop_operating
stays false. Because snd_pcm_running() is now false, period callbacks
return early without completing the drain, and closing the stream skips
both the stop trigger and snd_pcm_sync_stop(). On snd-dummy,
dummy_hrtimer_free() then frees an active hrtimer, triggering an ODEBUG
warning ("ODEBUG: free active" with hint dummy_hrtimer_callback).

Add the atomic_read(&runtime->buffer_accessing) < 0 check returning -EBADFD
to snd_pcm_pre_drain_init(), matching snd_pcm_pre_start(). Because
non-atomic operations hold buffer_accessing < 0 across their state checks
and final state updates, and snd_pcm_action(&snd_pcm_action_drain_init,
...) validates and transitions the substream (and any linked substreams)
under the stream lock, this prevents draining from starting a stream during
concurrent non-atomic state transitions without blocking normal
positive-count buffer accesses.

Also convert the initial pause-resume block in snd_pcm_drain() to
scoped_guard(pcm_stream_lock_irq, substream) and perform the same
buffer_accessing < 0 check there to avoid spuriously unpausing a paused
stream (for example, during a concurrent snd_pcm_reset()) only to fail
later in snd_pcm_pre_drain_init(). The check in snd_pcm_pre_drain_init()
remains necessary because the stream lock is released across
snd_pcm_update_linked_hw_ptr() and because it validates all substreams in a
linked group before any do_action runs.

Fixes: b9dada6bb7eb ("ALSA: dummy: Use the standard PCM sync_stop callback for hrtimer")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+b7d14fce3b99beadd809@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=b7d14fce3b99beadd809
Link: https://syzkaller.appspot.com/ai_job?id=7fec6400-81bc-4687-b403-54b14121b38f
To: <linux-sound@vger.kernel.org>
To: "Jaroslav Kysela" <perex@perex.cz>
To: "Takashi Iwai" <tiwai@suse.com>
To: "Takashi Iwai" <tiwai@suse.de>
Cc: "Cen Zhang" <zzzccc427@gmail.com>

---
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 50239b769..850d907d0 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2169,6 +2169,8 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_SUSPENDED:
 		return -EBADFD;
 	}
+	if (atomic_read(&runtime->buffer_accessing) < 0)
+		return -EBADFD; /* during hw_params, hw_free or prepare */
 	runtime->trigger_master = substream;
 	return 0;
 }
@@ -2259,11 +2261,13 @@ static int snd_pcm_drain(struct snd_pcm_substream *substream,
 	} else if (substream->f_flags & O_NONBLOCK)
 		nonblock = 1;
 
-	snd_pcm_stream_lock_irq(substream);
-	/* resume pause */
-	if (runtime->state == SNDRV_PCM_STATE_PAUSED)
-		snd_pcm_pause(substream, false);
-	snd_pcm_stream_unlock_irq(substream);
+	scoped_guard(pcm_stream_lock_irq, substream) {
+		if (atomic_read(&runtime->buffer_accessing) < 0)
+			return -EBADFD;
+		/* resume pause */
+		if (runtime->state == SNDRV_PCM_STATE_PAUSED)
+			snd_pcm_pause(substream, false);
+	}
 
 	result = snd_pcm_update_linked_hw_ptr(substream);
 	if (result < 0)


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
